basemva = 1000;  accuracy = 0.0001;  maxiter = 10;
% The impedances are expressed on a 1000 MVA base.
%       Bus  Bus   |V|  Ang   ---Load---      ---Gen---   Gen Mvar Injected
%       No.  code p.u.  Deg   MW     Mvar   MW   Mvar   Min   Max    Mvar
busdata=[1    1   1.060  0    00.0    0.0     0.0   0.0    0     0    0
         2    0   1.040  0    00.0    0.0     150   0.0    0    140   0
         3    0   1.030  0    00.0  120.0     100   0.0    0    90    0
         4    0   1.0    0     100    70      0.0   0.0    0     0    0
         5    0   1.0    0     90     30      0.0   0.0    0     0    0
         6    0   1.0    0   160.0   110.0    0.0   0.0    0     0    0];
         

%        Bus   Bus     R        X       1/2B
%        No.   No.    p.u.     p.u.     p.u.
linedata=[1     4    0.035/2  0.225/2    0.0065    1
          1     5    0.025/2  0.105/2    0.0045    1
          1     6    0.040/2  0.215/2    0.0055    1
          2     4    0.00     0.035/2    0.0000    1
          3     5    0.00     0.042/2    0.0000    1
          4     6    0.028/2  0.125/2    0.0035    1
          5     6    0.026/2  0.175/2    0.0300    1];
          
%         Gen.  Ra     Xd'
gendata=[ 1    0     0.20
          2    0     0.15
          3    0     0.25];

lfybus                              
lfnewton             
busout                 
Zbus=zbuildpi(linedata, gendata, yload)
symfault(linedata, Zbus, V)    
