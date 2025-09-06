
zdata1 = [ 0     1     0.00    0.20
           0     2     0.00    0.15
           0     3     0.00    0.25
           1     4     0.00    0.0225
           1     5     0.00    0.105
           1     6     0.00    0.215
           2     4     0.00    0.035
           3     5     0.00    0.042
           4     6     0.00    0.125
           5     6     0.00    0.175  ];
         

zdata0 = [ 0     1     0.00    0.06
           0     2     0.00    0.04+3*0.05
           0     3     0.00    0.08
           0     4     0.00    0.035
           0     5     0.00    0.042+3*.1
           1     4     0.00    0.400
           1     5     0.00    0.200
           1     6     0.00    0.390
           2     4      inf     inf
           3     5      inf     inf
           4     6     0.00    0.250
           5     6     0.00    0.350 ];
          
zdata2=zdata1;
Zbus0 = zbuild(zdata0)
Zbus1 = zbuild(zdata1)
Zbus2 = Zbus1;
LGFAULT(zdata0, Zbus0, zdata1, Zbus1, zdata2, Zbus2)
LLFAULT(zdata1, Zbus1,zdata2, Zbus2)
DLGFAULT(zdata0, Zbus0, zdata1, Zbus1, zdata2, Zbus2)
