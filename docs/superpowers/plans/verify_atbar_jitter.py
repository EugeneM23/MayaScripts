"""AT bar's JT (jitter) track on real curves, mayapy standalone; `weighted` as an argument runs weighted curves."""
import sys,random,math
import os
sys.path.insert(0,os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..','..','SkeldarAnim'))
import maya.standalone; maya.standalone.initialize()
import maya.cmds as c
from maya_atbar import core
core.graph_editor_visible=lambda:True
bad=0
def ok(n,v,x=''):
    global bad; bad+=not v; print('PASS' if v else 'FAIL',n,x)
c.undoInfo(state=True,infinity=True)
def snap(cv): return (c.keyframe(cv,q=True,tc=True),c.keyframe(cv,q=True,vc=True),c.keyTangent(cv,q=True,itt=True),c.keyTangent(cv,q=True,ott=True),[round(a,5) for a in c.keyTangent(cv,q=True,ia=True)],[round(a,5) for a in c.keyTangent(cv,q=True,oa=True)],c.keyTangent(cv,q=True,lock=True))
def ev(cv,a,b): return [c.keyframe(cv,q=True,eval=True,t=(a+i*.25,))[0] for i in range(int((b-a)*4)+1)]
W='weighted' in sys.argv
for tan in('auto','spline','linear','step'):
    for dense in(False,True):
        o=c.polyCube()[0]
        for a in('tx','rz','sx','v'):
            for t,v in((0,0),(10,8),(20,3),(30,9),(40,1)): c.setKeyframe(o,at=a,t=t,v=v if a!='v' else 1,itt=tan if tan!='step' else 'auto',ott=tan)
            if dense and a!='v':
                for t in range(1,40): c.setKeyframe(o+'.'+a,t=t,insert=True)
                c.keyTangent(o+'.'+a,itt='auto' if tan=='step' else tan,ott=tan)
        cvs=[c.keyframe(o+'.'+a,q=True,name=True)[0] for a in('tx','rz','sx','v')];
        if W: c.keyTangent(cvs[:3],e=True,weightedTangents=True)
        c.selectKey(clear=True)
        for cv in cvs: c.selectKey(cv,add=True,time=(10,30))
        before={cv:snap(cv) for cv in cvs}; out={cv:ev(cv,0,10)+ev(cv,30,40) for cv in cvs}; ins={cv:ev(cv,10,30) for cv in cvs}
        L='%s dense=%s '%(tan,dense)
        s=core.SliderSession('JT'); shape=max(abs(x-y) for cv in cvs for x,y in zip(ins[cv],ev(cv,10,30)))
        ok(L+'inserting keeps the shape',shape<1e-4,shape)
        s.apply(100); s.finish()
        d=[max(abs(x-y) for x,y in zip(out[cv],ev(cv,0,10)+ev(cv,30,40))) for cv in cvs]
        ok(L+'outside unchanged',max(d)<1e-4,max(d))
        m=[max(abs(x-y) for x,y in zip(ins[cv][::4],ev(cv,10,30)[::4])) for cv in cvs]; ok(L+'inside: 1 cm, 1 deg, .1 scale, visibility 0',all(abs(a-b)<1e-4 for a,b in zip(m,(1,1,.1,0))),m)
        sel=[len(c.keyframe(cv,q=True,sl=True,tc=True) or []) for cv in cvs]; ok(L+'block selected',sel[:3]==[21]*3,sel)
        c.undo(); ok(L+'one undo',all(snap(cv)==before[cv] for cv in cvs))
        s=core.SliderSession('JT'); s.apply(70); s.apply(0); s.finish()
        ok(L+'back at 0 leaves nothing',all(snap(cv)==before[cv] for cv in cvs))
print('FAILED',bad); sys.stdout.flush()

import time
o=c.polyCube()[0]
for a in('tx','ty','tz','rx','ry','rz'):
    for t in(0,120): c.setKeyframe(o,at=a,t=t,v=t/10.)
cvs=c.keyframe(o,q=True,name=True); c.selectKey(clear=True)
for cv in cvs: c.selectKey(cv,add=True,time=(0,120))
t=time.time(); s=core.SliderSession('JT'); t1=time.time(); s.apply(50); t2=time.time(); s.apply(60); t3=time.time(); s.finish()
print('6 curves x 120 frames: start %.2fs, first %.2fs, drag step %.3fs'%(t1-t,t2-t1,t3-t2)); sys.stdout.flush()
import ctypes; k=ctypes.windll.kernel32; k.GetCurrentProcess.restype=ctypes.c_void_p; k.TerminateProcess(ctypes.c_void_p(k.GetCurrentProcess()),0)
