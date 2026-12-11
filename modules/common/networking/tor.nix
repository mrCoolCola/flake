{pkgs, lib, config, ...}:{
  environment.systemPackages = with pkgs; [ webtunnel ];
  services.tor = rec {
    enable = true;
    client.enable = true;
    relay.onionServices = lib.mkMerge [
      {}
      (lib.optionalAttrs (!builtins.elem config.networking.hostName [ "host" "htpc" ]) {
        "retroshare" = {
          map = [{ port = 32111; target = { addr = "127.0.0.1"; port = 32111; };}];
          path = "/var/lib/tor/retroshare/";
        };
      })
    ];
    settings = {
      UseBridges = true;
      ClientTransportPlugin = "webtunnel exec ${pkgs.webtunnel}/bin/client";
      Bridge = let 
        set_sni = "sni-imitation=yandex.ru,google.com,dzen.ru,vk.com,mail.ru,ozon.ru,ya.ru,www.wildberries.ru,rutube.ru,www.avito.ru,ok.ru,vkvideo.ru";
      in [
        "webtunnel [2001:db8:1282:65f4:2ca9:5a32:1918:f31a]:443 EDF46C5F723F323521075F7F8D7E534700D1019E url=https://www.ryanwagner.phd/XObXIrY1IGy8FCmXJp4Rjb9A ver=0.0.3"
        "webtunnel [2001:db8:17e6:8669:9ae4:38cc:f71c:9577]:443 0242A01C5ED89032AB50911166698E75C2E84C89 url=https://galleria.bm-dataprotect.ch ver=0.0.1"
        "webtunnel [2001:db8:234d:72d0:9dca:d0d5:47ee:3e88]:443 E9EC35F8ABF781B05FF95F932BBC8EFC8F5E3700 url=https://skyblond.info/qN5l8Zpr9h8hBjFM4cxukw48 ver=0.0.1"
        "webtunnel [2001:db8:241b:a34e:64af:268f:ba0f:4b65]:443 233ABF8B1A65676DD31A4EE644635FF87D19E171 url=https://2cold.independentlyreview.com/Tor_WebTunnel ver=0.0.1"
        "webtunnel [2001:db8:2523:f3b1:21e7:c056:2823:b84d]:443 415F2F7017053333BB8AED35EFBF0C0ADF38D24C url=https://n.yogasku.ng/fuckputin ver=0.0.1"
        "webtunnel [2001:db8:266a:6ed5:8cad:e053:7e40:46af]:443 257CC5D70372447738F54E0C68D73639AF8ABA36 url=https://dallinbryce.com/AiBiyFEgV1Kh6jzNkBBUs3KP ver=0.0.3"
        "webtunnel [2001:db8:2c47:4df3:1bde:f2a:7d6:edc8]:443 DF343521735ABE129910A998817B3A93AA2390FE url=https://mensor.ch ver=0.0.4"
        "webtunnel [2001:db8:35c8:629c:c5f9:9167:6272:2e92]:443 9D542D1BCF5994FF21ED379AA68DD691F305E03C url=https://webtunnel.offblast.org/oaxifL26HqflyooEBmgvNgmt ver=0.0.3"
        "webtunnel [2001:db8:47e8:a46e:445b:2f6f:a8b0:605a]:443 230C4BDC223F6A0494C41EB2DE2694B98C635D13 url=https://albator.ravion.org ver=0.0.1"
        "webtunnel [2001:db8:49e2:b1f1:8193:df4a:5f7d:41b2]:443 D01A87AF2B3C6F664AEBD1C45D9EC3D06FBF48C9 url=https://foto.pho.be/qBctgmXaIUAzfXkQphtCQSTI ver=0.0.1"
        "webtunnel [2001:db8:4aa4:78dd:6e09:a383:6c47:1802]:443 230C4BDC223F6A0494C41EB2DE2694B98C635D13 url=https://albator.ravion.org/L59vmiDPK0nthIw3cZtYSFev ver=0.0.1"
        "webtunnel [2001:db8:4dce:3e6b:32a3:a054:788c:d7f0]:443 339281F7912780D8A7FB118A48A65FFBF92F043F url=https://mwumba.com/9f2jjnAR9LR1fInBy60tbS57 ver=0.0.1"
        "webtunnel [2001:db8:5e01:4e45:956e:bdcd:b32:d2f1]:443 F8D6810CEA0F34D806A66B5BD5B53B7B1509A3DA url=https://alden.page/iUS2jhRUixvSAS5neGoL0vAn ver=0.0.1"
        "webtunnel [2001:db8:5f24:a703:dbde:bec8:d285:d600]:443 EFCEA1B038931F73BA155FE1E5945BCEBD62212C url=https://ttt.enerhome.site/ttt_TOR_Cjy8764jkUtopY ver=0.0.1"
        "webtunnel [2001:db8:6195:44bf:6c67:d534:4f12:f0b2]:443 BA122CD1D40BA9F4732BE9A119C3097600D477E9 url=https://mwumba.com ver=0.0.1"
        "webtunnel [2001:db8:628e:4cc:75b8:a286:fd79:4e82]:443 4723A337C3F108B96EF7429EC3DD96F3222B589D url=https://api.mittarovo.cz/5E8310CF0A ver=0.0.4"
        "webtunnel [2001:db8:643c:34f7:f296:ce9f:fc39:7c42]:443 415F2F7017053333BB8AED35EFBF0C0ADF38D24C url=https://n.yogasku.ng/fuckputin8964tiananmenxjpnmsl ver=0.0.1"
        "webtunnel [2001:db8:6442:84:8e10:778c:8aaa:7a8e]:443 FDA4F037334BA25B7ECEBAC458350B588C57DA24 url=https://freeforall.camdvr.org/BrLxiuXhwTEx3qJxFEhOE3tA ver=0.0.1"
        "webtunnel [2001:db8:67ae:eddf:66cd:cbd0:eab4:8143]:443 439C2F45FA99C9255F079ACBF59060D3EC2C3637 url=https://push.hieronymus.uk/sheflashedthetorchasasignal ver=0.0.4"
        "webtunnel [2001:db8:67d0:5f08:c9a8:f2c8:d00e:9db6]:443 230C4BDC223F6A0494C41EB2DE2694B98C635D13 url=https://albator.ravion.org/ ver=0.0.1"
        "webtunnel [2001:db8:6c0d:f7a0:6ad:5393:9d93:2cf0]:443 DACF356FA8C1A7837FFCECBACCC2B5007D3EF69C url=https://google.com.gus.computer/E0RQ8uOu2AsnAREsSGNKbAqj ver=0.0.1"
        "webtunnel [2001:db8:7d43:34f7:85d8:c549:d810:3290]:443 C16189133575FA98ED8E7ECAC04643C3E5B6D4A9 url=https://proxy.txeq.xyz/0k5iQ0H15gDc9OTrBAi42Qja5jgh9Wzc ver=0.0.1"
        "webtunnel [2001:db8:90b3:8baf:14bd:bd83:2133:717]:443 DB9E6D6AB7A3C7C47682F31F6A7D5F819BA9276E url=https://cz.tradebotz.site/DmMthZQhWQLaiP6a6pygK3ho ver=0.0.4"
        "webtunnel [2001:db8:92c6:f555:c5bc:a40b:e762:5ca3]:443 CC7178BBFA80A917CDF495587FFCE4A7ED74FA7A url=https://balanced-unity.eu/CC7178BBFA80A917CDF495587FFCE4A7ED74FA7A ver=0.0.1"
        "webtunnel [2001:db8:9971:e9c7:2b64:916b:17f8:7775]:443 2F104EE04E1224CAFF6B8DFC62F83550CA2958DC url=https://learnstack.xyz/tohG1pieHieJ0eit43k ver=0.0.1"
        "webtunnel [2001:db8:a039:e191:6789:4cc1:ca5b:910e]:443 C7ECAE2B4BE83F322AEA4682D4AFEC3D6873A848 url=https://balanced-unity.eu/igHkmDEUUcXgzUmHoHrqDQWO ver=0.0.1"
        "webtunnel [2001:db8:a41d:377d:cbe7:43b4:4b57:8a79]:443 BB9D1C52CE7251DBB6B8B9A59C6D5B3C53C89606 url=https://ww2.buxnet.net/glHJZyvNDhneGdQUXokrEqef ver=0.0.3"
        "webtunnel [2001:db8:a923:d9c5:66c0:9674:6fb6:a526]:443 90F74ACFAE366AB7A442F4F6685E2179BD3A23FE url=https://samba.avhl.ru/L3S0hgHznlPUa0eGJXSedAj6 ver=0.0.3"
        "webtunnel [2001:db8:ba30:5074:c2e6:663:42e8:de84]:443 6C3C97ECF9D5984838CCFA4774C25E281E87E9D6 url=https://dns.rawbit.ninja/jbsEXCoUvbZLbd3taETimEfM ver=0.0.1"
        "webtunnel [2001:db8:c9b:bc88:3d6e:1c94:c0e9:b3f9]:443 908AAD3122B6D46E6CD7CE4BE03A6F9491EF4204 url=https://lowkeykick.site/199ea8c3e6efa36c7e56a280838830757b806540 ver=0.0.3"
        "webtunnel [2001:db8:da07:a178:646c:2d82:27a5:aa74]:443 CF0FB465964FD80892477909B3F771CDD3198F97 url=https://el-hacker.org/Tj95Vm4ZE4tSCsHcSx3Koyok ver=0.0.4"
        "webtunnel [2001:db8:db38:bf67:4350:a011:b323:aba8]:443 955F0FEF5D2EC860C0A1CEE9F6C24137A5DFE2D8 url=https://softcode.cloud/shel1phai9beXohpheHa ver=0.0.1"
        "webtunnel [2001:db8:e5bc:8e9c:ad33:b8fd:9144:51c1]:443 A5B806ACD121818224F9C6E6FAB391C82DA6006F url=https://cominonstrong.com/prlkxZ2jipAvSPfHouC118kS ver=0.0.2"
        "webtunnel [2001:db8:e8ec:2eca:914f:148:de19:6b5b]:443 CC7178BBFA80A917CDF495587FFCE4A7ED74FA7A url=https://balanced-unity.eu ver=0.0.1"
        "webtunnel [2001:db8:ee24:56fd:ae56:d9c5:5a60:50e9]:443 F5038BA595B75BD87A295CA6060214CCD4280F2F url=https://matrix.entreri.de/T7DftXeW40wIEkm15U0PHgwX ver=0.0.1"
        "webtunnel [2001:db8:f87:9991:eb2c:ee55:9794:8632]:443 1A60FE3FAE97BD5FAE8E8F2E9B94AA697D9467F8 url=https://oldradio.info/9bd85e2a09a7eb00e0d2a542d436fd632143df9e ver=0.0.3"
      ];
    };
  };
}