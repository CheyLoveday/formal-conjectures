# Lower-owner terminal primes 13 and 17

Let $p$ be odd and $S>1$ integral. Write $Q_p(S)=U_{(p-1)/2}(S)-U_{(p-3)/2}(S)$. If a lower-owner step is terminal, $p\mid(S-1)/2$, and every prime of $Q_p(S)$ is private and occurs to exponent at least two. Consequently any proof that $Q_p(S)$ is nonsquare forces a private prime to at least the third power. Its primitive $2p$-order gives $q\equiv\pm1\pmod{2p}$.

For $p=13$, put $C=128S^3-32S^2-84S+11$. Direct expansion gives

$$256Q_{13}(S)-C^2=-13(16S^2-24S+29)<0.$$

For $t=S-2\ge0$, the difference $256Q_{13}(S)-(C-1)^2$ equals $256t^3+1264t^2+2128t+892>0$. The positive integer $C$ therefore brackets $256Q_{13}$ strictly between successive squares.

For $p=17$, put $C=2048S^4-512S^3-1856S^2+304S+195$. Then

$$128^2Q_{17}(S)-C^2=17(1024S^3-1408S^2+736S-1273).$$

In $t=S-2$ the right side is $17408t^3+80512t^2+125664t+46903>0$. For $u=S-3\ge0$ the remaining gap $(C+1)^2-128^2Q_{17}(S)$ is $4096u^4+30720u^3+75520u^2+54144u+2448>0$. At $S=2$, $172^2<29681=Q_{17}(2)<173^2$. Thus $Q_{17}(S)$ is also nonsquare for all integral $S>1$. The proofs apply at any total Pell index.

Two wider statements follow from the same formulation. First $Q_p(S)\equiv(-1)^{(p-1)/2}p\pmod H$, $H=(S+1)/2$. If that signed prime is a quadratic nonresidue at any odd prime of $H$, the connector is nonsquare. If $2\mid H$ on a fully marked away-from-$p$ predecessor then $8\mid H$, so $p\equiv3,5\pmod8$ also forces a nonsquare. Second, for each fixed $p\ge7$, $Q_p$ has $(p-1)/2$ distinct roots given by $(z+z^{-1})/2$ for $z$ of exact order $2p$ up to inversion. The smooth projective model of $y^2=Q_p(S)$ has genus $\lfloor(p-3)/4\rfloor\ge1$. By Siegel's theorem integral $S$ yielding squares are finite. This provides a per-prime statement without an effective uniform cutoff. Terminal connectors which contain private prime cubes remain possible under these tests.
