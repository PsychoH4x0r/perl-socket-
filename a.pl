#!/usr/bin/perl -w
use strict;
use IO::Socket;

sub Wait {
    wait; # wait needed to keep <defunct> pids from building up
}

$SIG{CHLD} = \&Wait;

my $server = IO::Socket::INET->new(
    LocalPort   => 1337,    # Port 2020
    Type        => SOCK_STREAM,
    Reuse       => 1,
    Listen      => 10) or die "$@\n";
my $client;

while($client = $server->accept()) {
    select $client;
    print $client "HTTP/1.0 200 OK\r\n";
    print $client "Content-type: text/html\r\n\r\n";
    print $client '<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HACKED BY UNKNOWN1337</title>
<style>
body {
    background: #000;
    color: #0f0;
    font-family: monospace;
    margin: 50px;
}
.line {
    border-top: 1px solid #0f0;
    margin: 10px 0;
}
.touch {
    color: #f00;
    cursor: pointer;
    margin-top: 20px;
    text-decoration: underline;
}
</style>
</head>
<body>

HACKED BY UNKNOWN1337<br>
<div class="line"></div>
<br>
Greetz:<br>
- vlain1337<br>
- burjo<br>
- Didox<br>
- Subhan1337<br>
- 𐤓𐤀𐤉--404<br>
<br>
<div class="line"></div>
<br>
Affiliated:<br>
Manusia Biasa Team - Clanx12<br>
Indoxploit - KECOAK ELEKTRONIK<br>
Anon Sec Team - Lulz Ghost Team<br>
<br>
<div class="line"></div>
<br>
<div class="touch" onclick="window.location.href='https://Unknown1337.my.id'">[ TOUCH ME ]</div>
<br>
<audio controls autoplay loop>
  <source src="https://l.top4top.io/m_3586xlq6a1.mp3" type="audio/mpeg">
</audio>

</body>
</html>';
}
continue {
    close($client); #kills hangs
    kill CHLD => -$$;
}
