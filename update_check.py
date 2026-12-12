"""Read-only update discovery. Installation is intentionally not implemented."""
import json
import re
import urllib.request

VERSION = '0.9.0'
FEED = 'https://raw.githubusercontent.com/gamezsantiplay-dotcom/Pyro-Desktop-Manager/main/updates/alpha.json'

def version_tuple(value):
    if not isinstance(value, str) or not re.fullmatch(r'[0-9]{1,6}\.[0-9]{1,6}\.[0-9]{1,6}', value):
        raise ValueError('Invalid version')
    return tuple(map(int, value.split('.')))

def check():
    try:
        with urllib.request.urlopen(FEED, timeout=8) as response:
            raw = response.read(65537)
        if len(raw) > 65536:
            raise ValueError('Feed too large')
        data = json.loads(raw)
        if data.get('schema') != 1 or data.get('channel') != 'alpha':
            raise ValueError('Invalid feed')
        release = data['release']
        if release is None:
            return 'No update published.'
        version = release['version']
        if version_tuple(version) > version_tuple(VERSION):
            return 'Update announced: ' + version + ' (installation not enabled yet).'
        return 'No newer version announced.'
    except Exception:
        return 'Unable to verify update feed.'
