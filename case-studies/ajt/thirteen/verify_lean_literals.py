#!/usr/bin/env python3
"""Parse kernel13 / multipliers13seven out of the generated Lean file and compare with the JSON
(and with an independent recomputation of the Krawtchouk table). Usage: verify_literals.py CERT.json OUT.lean"""
import json, re, sys
from math import comb
cert = json.load(open(sys.argv[1])); src = open(sys.argv[2]).read()
def grab(start, end):
    i = src.index(start) + len(start); j = src.index(end, i)
    return src[i:j]
def parse_mat(s):
    s = s.strip(); assert s.startswith('!![') and s.endswith(']')
    return [[int(x) for x in r.split(',')] for r in s[3:-1].split(';')]
def parse_vec(s):
    s = s.strip(); assert s.startswith('![') and s.endswith(']')
    return [int(x) for x in s[2:-1].split(',')]
K = parse_mat(grab('def kernel13 : WeightTable 13 :=', 'def multipliers13seven'))
u = parse_vec(grab('  u := ', '\n  v :='))
v = parse_vec(grab('  v := ', '\n  t :='))
t = parse_mat(grab('  t := ', '\n\n/--'))
n = 13
Kref = [[sum((-1) ** s * 4 ** (a - s) * comb(i, s) * comb(n - i, a - s) for s in range(a + 1))
         for i in range(n + 1)] for a in range(n + 1)]
assert K == Kref, 'kernel13 != Krawtchouk table'
assert u == cert['u'] and v == cert['v'] and t == cert['t'], 'multipliers differ from JSON'
print('verify_literals: kernel13 = kraw(5,13), u/v/t = JSON (%dx%d)' % (len(t), len(t[0])))
