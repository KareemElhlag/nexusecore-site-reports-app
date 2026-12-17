#!/usr/bin/env python3
"""Loopback-only disposable SiteReports gateway fixture; never use for production."""
import argparse
from base64 import urlsafe_b64encode
from datetime import datetime, timedelta, timezone
from email.parser import BytesParser
from email.policy import default
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import json
import re
from urllib.parse import urlsplit
from uuid import uuid4

SITES = '/api/v1/site-reports'
OWNER = '10000000-0000-4000-8000-000000000001'
PROJECT = '10000000-0000-4000-8000-000000000002'
ENGINEER = '10000000-0000-4000-8000-000000000003'
TENANT = '10000000-0000-4000-8000-000000000004'
REPORT = '10000000-0000-4000-8000-000000000005'
PROJECT_NAME = 'برج النخيل'
TOKEN = 'fixture.' + urlsafe_b64encode(json.dumps({'sub': OWNER}).encode()).decode().rstrip('=') + '.fixture'


class Gateway(SimpleHTTPRequestHandler):
    reports = {}
    photos = {}
    writes = []
    online = True

    def reply(self, value=None, status=200, errors=()):
        body = json.dumps({'isSuccess': status < 400, 'data': value, 'errors': list(errors)}, ensure_ascii=False).encode()
        self.send_response(status)
        self.send_header('Content-Type', 'application/json; charset=utf-8')
        self.send_header('Content-Length', str(len(body)))
        self.send_header('Cache-Control', 'no-store')
        self.end_headers()
        self.wfile.write(body)

    def raw(self):
        return self.rfile.read(int(self.headers.get('Content-Length', '0')))

    def json(self):
        return json.loads(self.raw() or '{}')

    def authorized(self):
        if not type(self).online:
            self.reply(status=503)
            return False
        if self.headers.get('Authorization') != 'Bearer ' + TOKEN or self.headers.get('X-Tenant-Id') != TENANT:
            self.reply(status=401)
            return False
        return True

    def do_GET(self):
        route = urlsplit(self.path).path
        if route == '/__fixture/state':
            return self.reply({'online': self.online, 'writes': self.writes, 'reports': self.reports})
        if not route.startswith(SITES):
            return super().do_GET()
        if not self.authorized():
            return
        if route == SITES + '/me/engineer':
            return self.reply({'id': ENGINEER, 'name': 'مهندس الموقع التجريبي', 'userId': OWNER, 'subcontractorId': None, 'phone': None})
        if route == SITES + '/projects':
            return self.reply([{'id': PROJECT, 'name': PROJECT_NAME}])
        if route == SITES + '/reports':
            return self.reply([v['report'] for v in self.reports.values()])
        if route == SITES + '/workers/search':
            return self.reply([
                {'id': '10000000-0000-4000-8000-000000000006', 'name': 'علي', 'trade': 'نجار', 'source': 'Local'},
                {'id': '10000000-0000-4000-8000-000000000007', 'name': 'حسن', 'trade': 'كهربائي', 'source': 'HrEmployee'},
            ])
        match = re.fullmatch(re.escape(SITES) + r'/reports/([^/]+)(?:/attachments/([^/]+))?', route)
        if not match or match[1] not in self.reports:
            return self.reply(status=404)
        if not match[2]:
            return self.reply(self.reports[match[1]])
        photo = self.photos.get((match[1], match[2]))
        if not photo:
            return self.reply(status=404)
        self.send_response(200)
        self.send_header('Content-Type', 'application/octet-stream')
        self.send_header('Content-Disposition', 'attachment; filename="fixture.jpg"')
        self.send_header('Content-Length', str(len(photo)))
        self.end_headers()
        self.wfile.write(photo)

    def do_POST(self):
        route = urlsplit(self.path).path
        if route == '/__fixture/network':
            type(self).online = bool(self.json()['online'])
            return self.reply()
        if route in ['/api/v1/auth/login', '/api/v1/auth/refresh']:
            body = self.json()
            if route.endswith('/login') and (body.get('username'), body.get('password')) != ('engineer', 'fixture-password'):
                return self.reply(status=400)
            return self.reply({'accessToken': TOKEN, 'tenantId': TENANT,
                'expiresUtc': (datetime.now(timezone.utc) + timedelta(hours=2)).isoformat(), 'refreshToken': None})
        if route == '/api/v1/auth/revoke':
            self.raw()
            return self.reply()
        if not self.authorized():
            self.raw()
            return
        if route == SITES + '/reports/ai-draft':
            if not self.json().get('text'):
                return self.reply(status=400)
            return self.reply({'draft': {'manpowerCount': 12, 'weather': 'مشمس', 'generalNotes': 'جولة ميدانية',
                'workItems': [{'title': 'صب الخرسانة', 'details': 'الطابق الثاني'}], 'workers': [],
                'materials': [], 'issues': [], 'lowConfidenceFields': ['/manpowerCount']}, 'remainingTokens': 766})
        if route == SITES + '/reports':
            body = self.json()
            if body['engineerId'] != ENGINEER or body['projectId'] != PROJECT:
                return self.reply(status=400)
            self.writes.append('create')
            report_id = REPORT if not self.reports else str(uuid4())
            d = body['draft']
            row = {'id': report_id, 'projectId': PROJECT, 'projectName': PROJECT_NAME, 'engineerId': ENGINEER,
                   'status': 'Draft', 'revision': str(uuid4()), 'manpowerCount': d['manpowerCount'], 'reportDate': d['reportDate']}
            self.reports[report_id] = {**d, 'report': row, 'attachmentIds': []}
            return self.reply(row)
        match = re.fullmatch(re.escape(SITES) + r'/reports/([^/]+)/(attachments|submit)', route)
        if not match or match[1] not in self.reports:
            return self.reply(status=404)
        report = self.reports[match[1]]
        row = report['report']
        if match[2] == 'submit':
            if self.json().get('revision') != row['revision'] or row['status'] != 'Draft':
                return self.reply(status=409)
            self.writes.append('submit')
            row.update(status='Submitted', revision=str(uuid4()))
            return self.reply(row)
        msg = BytesParser(policy=default).parsebytes(f'Content-Type: {self.headers["Content-Type"]}\r\n\r\n'.encode() + self.raw())
        fields = {p.get_param('name', header='content-disposition'): p for p in msg.iter_parts()}
        if 'revision' not in fields or fields['revision'].get_payload(decode=True).decode() != row['revision'] or 'file' not in fields:
            return self.reply(status=409)
        self.writes.append('photo')
        photo_id = str(uuid4())
        self.photos[(match[1], photo_id)] = fields['file'].get_payload(decode=True)
        report['attachmentIds'].append(photo_id)
        row['revision'] = str(uuid4())
        return self.reply({'attachmentId': photo_id, 'revision': row['revision']})

    def do_PUT(self):
        if not self.authorized():
            self.raw()
            return
        report = self.reports.get(self.path.rsplit('/', 1)[-1])
        data = self.json()
        if not report:
            return self.reply(status=404)
        if data['revision'] != report['report']['revision']:
            return self.reply(status=409)
        self.writes.append('update')
        d = data['draft']
        report.update(d)
        report['report'].update(revision=str(uuid4()), manpowerCount=d['manpowerCount'], reportDate=d['reportDate'])
        self.reply(report['report'])


def start(root, port):
    return ThreadingHTTPServer(('127.0.0.1', port), lambda *a, **kw: Gateway(*a, directory=str(root), **kw))


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--port', type=int, default=8081)
    p.add_argument('--root', type=Path, default=Path('build/web'))
    args = p.parse_args()
    with start(args.root, args.port) as server:
        print(f'http://127.0.0.1:{server.server_port}', flush=True)
        server.serve_forever()
