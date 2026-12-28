class LightnowProxy < Formula
  include Language::Python::Virtualenv

  desc "LightNow client for MCP Gateway and AI Gateway"
  homepage "https://github.com/lightnow-ai/lightnow-proxy"
  url "https://files.pythonhosted.org/packages/c3/d3/a27c4a7f7637bb4b7b62ffee3c95f3a5d9dc259e7018cf13ff89f95c6728/lightnow_proxy-2.0.1-cp311-abi3-macosx_14_0_arm64.whl", using: :nounzip
  version "2.0.1"
  sha256 "47432d665dd989c3042b48e505993cd12640e0054312c9efd09427f14a025e61"
  # Apache-2.0 client with a separately licensed native inspection engine.
  license :cannot_represent

  depends_on arch: :arm64
  depends_on "libyaml"
  depends_on macos: :sonoma
  depends_on "python@3.13"

  conflicts_with "lightnow-cli", because: "both install the lightnow command"

  # Preserve the signed @rpath install name of the native engine.
  preserve_rpath

  resource "annotated-doc" do
    url "https://files.pythonhosted.org/packages/5e/b1/9530d6bee606979d54501adcc767d958a38929827f11a524b0d93429d2ad/annotated_doc-0.0.7-py3-none-any.whl", using: :nounzip
    sha256 "6bc31bbbec6dfaaedc1676dbc11dbda96fe22a2b5c400e9ebad113fec44a9dc6"
  end

  resource "annotated-types" do
    url "https://files.pythonhosted.org/packages/99/91/8acff4f5e50511b911bbccb72b8628a49c68ce14148cd9f6431094859a90/annotated_types-0.8.0-py3-none-any.whl", using: :nounzip
    sha256 "f072f4d804ea359e4eaf198b1af7a8b0943881a87f31bb764f8bf219bb9419e0"
  end

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/a9/16/7757fb84c819accc7d7e9af5291b261e4abb8627ee040f99e7d35ef2457a/anyio-4.16.0-py3-none-any.whl", using: :nounzip
    sha256 "c66ae634e0b8228396b801741beb3294326d4b6102f7bba4041c0dfb58c29026"
  end

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/64/b4/17d4b0b2a2dc85a6df63d1157e028ed19f90d4cd97c36717afef2bc2f395/attrs-26.1.0-py3-none-any.whl", using: :nounzip
    sha256 "c647aa4a12dfbad9333ca4e71fe62ddc36f4e63b2d260a37a8b83d2f043ac309"
  end

  resource "authlib" do
    url "https://files.pythonhosted.org/packages/9c/a2/eac4b72d1519d48490ad74bf1132321301331d861677efbb8153f29e65f2/authlib-1.10.0-py3-none-any.whl", using: :nounzip
    sha256 "6bd720624b7c8ff9ac2bf31ef88d7e957be6f2f0feccea5062a0aae713abe701"
  end

  resource "blis" do
    url "https://files.pythonhosted.org/packages/90/63/039e84ba38b34a57ee7b0e22c00113db76061123f391370e02eeb249ab4d/blis-1.3.4-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "82f7e3b9fef35e895133662a811232d20fed9364546331eefb5a845f2decd98e"
  end

  resource "catalogue" do
    url "https://files.pythonhosted.org/packages/9e/96/d32b941a501ab566a16358d68b6eb4e4acc373fab3c3c4d7d9e649f7b4bb/catalogue-2.0.10-py3-none-any.whl", using: :nounzip
    sha256 "58c2de0020aa90f4a2da7dfad161bf7b3b054c86a5f09fcedc0b2b740c109a9f"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/6d/39/5eec3296860b94ac20bb8ed807725b88f6adfab3f343df592afd975f5f86/certifi-2026.11.20-py3-none-any.whl", using: :nounzip
    sha256 "7422df25243767b9877031a2248cb14d09ddac9beee846f4cef3d5c9191d488f"
  end

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/55/41/4c7042f317b9217502988f0873af87e16ad606dc20f84e546e3e6ce9764c/cffi-2.1.1-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "19ee6127ee34de7d83ce3d371ebc5ed91addbdcc39f9ab15ce4eb35a4e534971"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/75/59/47eca4000f8367014c2e1be786aa82bd8702120f24749853e6297eb8217b/charset_normalizer-3.5.3-cp313-cp313-macosx_10_13_universal2.whl", using: :nounzip
    sha256 "499e4bbeb1e79b14756311a1d12cb88112f244423e152d80981d9bcaff3279fa"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/31/7d/164b7ffc8624fe9efb4221bf9af485d5c1e41b9ae118045d2b6dc5457d8b/click-8.5.1-py3-none-any.whl", using: :nounzip
    sha256 "8bb5376d2006950386f8c6427613334a2acadc5f559cb80e638d00b4df957e37"
  end

  resource "cloudpathlib" do
    url "https://files.pythonhosted.org/packages/97/aa/c333f1be2afab2d033d51a66cb105f4bfc885b0c546e1168fb889a416b9d/cloudpathlib-0.26.0-py3-none-any.whl", using: :nounzip
    sha256 "abcd7f54bcbb2fbb79c0e96b79241f08866760aee6276586882b3558672d571b"
  end

  resource "confection" do
    url "https://files.pythonhosted.org/packages/1d/65/411a5a4a83c98c907c5a76906fad35c6841e7ca9370165a625696ffdc71a/confection-1.3.4-py3-none-any.whl", using: :nounzip
    sha256 "6c2e1ae87de7d989a79bdb62977eb9c43c28fb3371f3462492667eb0520e6796"
  end

  resource "creditcard-identifier" do
    url "https://files.pythonhosted.org/packages/18/64/876e25e33f29bd30b771f27a9f09a4e5dac12cf248a1e5ea6470058fc0f1/creditcard_identifier-2.3.0-py3-none-any.whl", using: :nounzip
    sha256 "2e764122744136333a1282c4e4f014bdd24667369d2ce7249d9f7574a555e243"
  end

  resource "cryptography" do
    url "https://files.pythonhosted.org/packages/49/7f/8e4e67c45d820ac683a7c99e0542f2f2a30cc7431f1233bda41669edbd29/cryptography-51.0.1-cp311-abi3-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "bd30acaa76c9f3a0037cb2a9250558bf207b98b9fc97dc1322654986f8a789c2"
  end

  resource "cymem" do
    url "https://files.pythonhosted.org/packages/f3/d3/a75eaf6f0d864f0f301faa1f090df7478483db167468d934e2c6252e6bc1/cymem-2.0.16-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "5be60259d92ddcaa13e66c83a0902e39f04a5d5a34c0feeba42427161852c111"
  end

  resource "detect-secrets" do
    url "https://files.pythonhosted.org/packages/4e/5e/4f5fe4b89fde1dc3ed0eb51bd4ce4c0bca406246673d370ea2ad0c58d747/detect_secrets-1.5.0-py3-none-any.whl", using: :nounzip
    sha256 "e24e7b9b5a35048c313e983f76c4bd09dad89f045ff059e354f9943bf45aa060"
  end

  resource "dnspython" do
    url "https://files.pythonhosted.org/packages/1e/0c/5346358b3a20275d256978c35203ddc2c8617f78c1b23795b79ba22ced6d/dnspython-2.9.2-py3-none-any.whl", using: :nounzip
    sha256 "af15f7d385a6ae2fb35a796fde2138004c8c42c7389090e2addc83e3b3340fd8"
  end

  resource "email-validator" do
    url "https://files.pythonhosted.org/packages/b8/8b/99e715c59560afa0bf68f21ed16eec794d94293945f57934b70c5255d741/email_validator-2.4.0-py3-none-any.whl", using: :nounzip
    sha256 "4454e41c4e1c6b6caee34a1dc71d5e736791562be8fd179b02e298f796522684"
  end

  resource "filelock" do
    url "https://files.pythonhosted.org/packages/98/67/9a25620cfe8714d1cbc824dfa137726f51c3f96907d03481d59dc4b9a826/filelock-4.7.0-py3-none-any.whl", using: :nounzip
    sha256 "4683ff145006a0a568ae9ebcacedab5b7c36974ff1852beb8d24eb543b68769b"
  end

  resource "grpcio" do
    url "https://files.pythonhosted.org/packages/8b/9e/7b6f98bb2fc8149ad81e0b2f18ec61a2df88cb4525a41b9dd13af09c3c4a/grpcio-1.86.0-cp313-cp313-macosx_11_0_universal2.whl", using: :nounzip
    sha256 "6cad3d405f2e6e4d2d3fbfe067bd9831cc1e90a7425c759534ff7ce4d60721b0"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/04/4b/29cac41a4d98d144bf5f6d33995617b185d14b22401f75ca86f384e87ff1/h11-0.16.0-py3-none-any.whl", using: :nounzip
    sha256 "63cf8bbe7522de3bf65932fda1d9c2772064ffb3dae62d55932da54b31cb6c86"
  end

  resource "httpcore" do
    url "https://files.pythonhosted.org/packages/7e/f5/f66802a942d491edb555dd61e3a9961140fd64c90bce1eafd741609d334d/httpcore-1.0.9-py3-none-any.whl", using: :nounzip
    sha256 "2d400746a40668fc9dec9810239072b40b4484b640a8c38fd654a024c7a1bf55"
  end

  resource "httpcore2" do
    url "https://files.pythonhosted.org/packages/83/18/be7c49a7aa79290e42d8458b6d011d6f10f08f5d2f610fe9a35ed973cf60/httpcore2-2.18.2-py3-none-any.whl", using: :nounzip
    sha256 "cd1679a427a9ae15145b8c5489d38f1a2e3eaf800c6172ad5047c4eb0fececf9"
  end

  resource "httptools" do
    url "https://files.pythonhosted.org/packages/9c/04/223994f8589750d2a36ceb43203e739cf75bd9e12c226680d73567766908/httptools-0.9.0-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "4fb995082fe41ec410b33c48b54fb1d44abb8a6ee762c31e8c42519e8c3a30a9"
  end

  resource "httpx" do
    url "https://files.pythonhosted.org/packages/82/c6/dddba524648da23345e446e6413530474e19e44122dba752d34ae7c4ae57/httpx-0.29.0-py3-none-any.whl", using: :nounzip
    sha256 "6734dcf742ced6e8018e45d3f9f7728975b6b3e1085a24f3e2c056069d858bd1"
  end

  resource "httpx2" do
    url "https://files.pythonhosted.org/packages/89/cf/47238c5b6763fb4467dd13e2b5a2c17b95bf96838280421a8f9818655c9b/httpx2-2.18.2-py3-none-any.whl", using: :nounzip
    sha256 "fd5a5442460e9ee9ca8c20cb8a804353a6405b53ede0deb63eecc530e357acc9"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/30/a7/caf58945e4b58d65a2e1600a58874c054186ed409c4ea39de423a0862dcb/idna-3.22-py3-none-any.whl", using: :nounzip
    sha256 "31a31af1332d71003834bba75d6ace36b5c68932a27e803d745d3fb0e78988e4"
  end

  resource "jinja2" do
    url "https://files.pythonhosted.org/packages/62/a1/3d680cbfd5f4b8f15abc1d571870c5fc3e594bb582bc3b64ea099db13e56/jinja2-3.1.6-py3-none-any.whl", using: :nounzip
    sha256 "85ece4451f492d0c13c5dd7c13a64681a86afae63a5f347908daf103ce6d2f67"
  end

  resource "joserfc" do
    url "https://files.pythonhosted.org/packages/5e/7e/7ffaae13415e8f51c8e8d5d1845f2de7a27ebf2717e97a38d7e7446d6030/joserfc-1.8.0-py3-none-any.whl", using: :nounzip
    sha256 "176b836ac7ed9a46a88629e24076314b475f33a75d0bad7f26146e572eed7c79"
  end

  resource "jsonschema" do
    url "https://files.pythonhosted.org/packages/69/90/f63fb5873511e014207a475e2bb4e8b2e570d655b00ac19a9a0ca0a385ee/jsonschema-4.26.0-py3-none-any.whl", using: :nounzip
    sha256 "d489f15263b8d200f8387e64b4c3a75f06629559fb73deb8fdfb525f2dab50ce"
  end

  resource "jsonschema-specifications" do
    url "https://files.pythonhosted.org/packages/41/45/1a4ed80516f02155c51f51e8cedb3c1902296743db0bbc66608a0db2814f/jsonschema_specifications-2025.9.1-py3-none-any.whl", using: :nounzip
    sha256 "98802fee3a11ee76ecaca44429fda8a41bff98b00a0f2838151b113f210cc6fe"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/18/9e/fe8e0e95757f448e97099819bdfcd0efeea28b85abb4944c13fa9165fe16/markdown_it_py-4.4.0-py3-none-any.whl", using: :nounzip
    sha256 "54aabf22be5c222fb6267aa11bed4c616658c7cee1ba0dc9bd87a1e3258395ad"
  end

  resource "markupsafe" do
    url "https://files.pythonhosted.org/packages/ca/e0/4030bea613677e333c8a2c901fd405055f657f9d06acba5b7357984b6ef7/markupsafe-3.0.4-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "73e77980c7207854f00fc4e71fb1626868d5740ab4012623d55c7a99ad122a72"
  end

  resource "mcp" do
    url "https://files.pythonhosted.org/packages/d5/76/065b985741857b145f8b3bec92548f39ae1781d52f58e21c583c5a34ca46/mcp-2.4.1-py3-none-any.whl", using: :nounzip
    sha256 "172d0b4eca9ec477363d66482792d4f94fffed40d63983403bf4ed9d179f0681"
  end

  resource "mcp-types" do
    url "https://files.pythonhosted.org/packages/ed/d4/f2a4bf200fc0511a73e198e621ff197f4a851df90f4b9bc1d4afa5beb6ae/mcp_types-2.4.1-py3-none-any.whl", using: :nounzip
    sha256 "7de6ba58ee5448a5609e7b78781c84bea90d6dbf624eaee0f62ff1adc8be8f3a"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl", using: :nounzip
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

  resource "murmurhash" do
    url "https://files.pythonhosted.org/packages/0f/69/dedf8a78f120791b80f9a5aa26ac48216a10e8e500d12c0f3bb65eddfe93/murmurhash-1.0.16-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "950567da7f2c2f6f7c402d5cb8bbb65b78365167be20713114e78daee8e15207"
  end

  resource "numpy" do
    url "https://files.pythonhosted.org/packages/97/12/70b5d0d7c15e1ebb8a6a84a8caa1d19e181d84fb58bb6d70aca29099dec1/numpy-2.4.6-cp313-cp313-macosx_14_0_arm64.whl", using: :nounzip
    sha256 "043191bfa8eab18c776647b62723ac9dddece59743b13f49b2016094129c2b3f"
  end

  resource "opentelemetry-api" do
    url "https://files.pythonhosted.org/packages/df/7a/5fb1f2575720f2eede57a24fa0b30a44b12e38d3ca1ca1268a4df2b6475b/opentelemetry_api-1.46.2-py3-none-any.whl", using: :nounzip
    sha256 "fabde235081afc2c5a5203d5df75e15297720295c423a6258ac729b60d6ac15e"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/ba/7b/5504f91c9c2733f693d7759e50ede5d27119d4da7e5836c46d3b5ff81d56/packaging-26.4-py3-none-any.whl", using: :nounzip
    sha256 "81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2"
  end

  resource "phonenumbers" do
    url "https://files.pythonhosted.org/packages/28/3a/77a13bee1669b218842e2ec49f1e8c13fc35585863d7faf39f78645fc726/phonenumbers-9.0.46-py2.py3-none-any.whl", using: :nounzip
    sha256 "d136471fcdcffcb335afe2707fbb741cc6e607186ca0e067922714a4ff352b83"
  end

  resource "preshed" do
    url "https://files.pythonhosted.org/packages/88/8f/e20e64573988528785447a6893b2e7ab287ecfd85b3888e978b28812fd20/preshed-3.0.13-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "7770987c2e57497cd26124a9be5f652b5b3ccd0def89859ab0da8bca6144a3de"
  end

  resource "presidio-analyzer" do
    url "https://files.pythonhosted.org/packages/ac/15/1963007bc880b48c733b4bb3802e7001a3f831d117b5f6f82ca46f2e9b10/presidio_analyzer-2.2.366-py3-none-any.whl", using: :nounzip
    sha256 "ae5f29b92d3751521ecc6e5d59b93167381488692c371f9816af72681d3592a9"
  end

  resource "protobuf" do
    url "https://files.pythonhosted.org/packages/32/72/98342feb672507c8f3a69e34b4fa8961f608edba5c1a48a6f47156d92cb5/protobuf-7.36.2-cp310-abi3-macosx_10_9_universal2.whl", using: :nounzip
    sha256 "cbc70b17ee27e28894c7fee8bb04be1abead49e936bc70eb60052531eee2079e"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/b6/ae/315bbeee126a769cbde43cf4908acb4b40408d8bf8bbf334dd7368d8dadf/pycparser-3.12-py3-none-any.whl", using: :nounzip
    sha256 "a076f3f489b39b43ed13563a1dafe42447445bec2e294154ec5c57fcdda4c85e"
  end

  resource "pydantic" do
    url "https://files.pythonhosted.org/packages/8a/8c/824a686c4ba815ddb0722f9e66272088bccd4e1ae1d2f7015375e4a4fc7f/pydantic-2.14.4-py3-none-any.whl", using: :nounzip
    sha256 "653a2ad9f6d8858529c77c72717d0ea991d6c6837fe683246b2f4b2bbfc3fadc"
  end

  resource "pydantic-core" do
    url "https://files.pythonhosted.org/packages/6f/8a/53d7448d3e0c3fd8fb30621ef493e5340d6779f80cba2d515fc81915f96e/pydantic_core-2.50.5-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "639a51931869c0594d8723b2f529c547db1aa33dc9571d001dc205d896170c08"
  end

  resource "pydantic-settings" do
    url "https://files.pythonhosted.org/packages/d3/35/b4540541f66c9bd9508e44e1147af2032a43bed1f279a696c22dfa4e0e4e/pydantic_settings-2.16.4-py3-none-any.whl", using: :nounzip
    sha256 "4847e7bee4579e8cc3c74beb22e462807270811e6aaadb4d07271a481e9daa75"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/1e/69/7571ad1e4f4bc84a53d917d18e4cf0b75c2c71b2ee5baeb44637a91c47f6/pygments-2.21.1-py3-none-any.whl", using: :nounzip
    sha256 "25abec17e464ad42ce80606a0f2f9d9097c59868e168ec41f28620c1d74f15e6"
  end

  resource "pyjwt" do
    url "https://files.pythonhosted.org/packages/50/ca/44de4e75f8aadc457f0634be3b542815078ded46dca30efb960edeecad6e/pyjwt-2.15.1-py3-none-any.whl", using: :nounzip
    sha256 "42d59d631f7768a1028a64c7ff581a9bf7519804daf91fc5b6c56e30eec5e193"
  end

  resource "python-dotenv" do
    url "https://files.pythonhosted.org/packages/d8/a4/fcf237989bf55cbec89815d0520bc804748ff216537b905b8bc1efa902b6/python_dotenv-1.2.5-py3-none-any.whl", using: :nounzip
    sha256 "073c49d7fb901a4825ab4a42bb8c4b18e1a13b7b920344888a6f40dc1f9ae300"
  end

  resource "python-multipart" do
    url "https://files.pythonhosted.org/packages/f5/0e/090c52b122d8ec5fa37942c1410fea9cf04ce98bca0c84dde7f0aa11594d/python_multipart-0.0.34-py3-none-any.whl", using: :nounzip
    sha256 "ebacd224bd686eee2f9aa1066a657affe07435a185834e05e5235e2e59173e91"
  end

  resource "python-stdnum" do
    url "https://files.pythonhosted.org/packages/2f/61/aa32d9c79f83a2fae033cd6496fb2a24aba918d31c73704271dfcfb48375/python_stdnum-2.2-py3-none-any.whl", using: :nounzip
    sha256 "bdf98fd117a0ca152e4047aa8ad254bae63853d4e915ddd4e0effb33ba0e9260"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/8b/87/1a880870af3b20046734a240d26cef63c8233c4decbed3cdcc8d04314004/pyyaml-6.0.5-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "a4b16f83777eef76db37cc56ff6a00db7a9fd140e3b3eac8e3c10ba8bde7fe9b"
  end

  resource "referencing" do
    url "https://files.pythonhosted.org/packages/2c/58/ca301544e1fa93ed4f80d724bf5b194f6e4b945841c5bfd555878eea9fcb/referencing-0.37.0-py3-none-any.whl", using: :nounzip
    sha256 "381329a9f99628c9069361716891d34ad94af76e461dcb0335825aecc7692231"
  end

  resource "regex" do
    url "https://files.pythonhosted.org/packages/70/ea/86fa0489c6eaf99d4b02654a434cf3942c7fd85038c7e315f2e7c073bee0/regex-2026.11.30-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "08e1070421c3d43eb73b8d54d3852e9adaf89a016aaf2ab8ba8618a98be38406"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/a0/f4/c67b0b3f1b9245e8d266f0f112c500d50e5b4e83cb6f3b71b6528104182a/requests-2.34.2-py3-none-any.whl", using: :nounzip
    sha256 "2a0d60c172f83ac6ab31e4554906c0f3b3588d37b5cb939b1c061f4907e278e0"
  end

  resource "requests-file" do
    url "https://files.pythonhosted.org/packages/e1/d5/de8f089119205a09da657ed4784c584ede8381a0ce6821212a6d4ca47054/requests_file-3.0.1-py2.py3-none-any.whl", using: :nounzip
    sha256 "d0f5eb94353986d998f80ac63c7f146a307728be051d4d1cd390dbdb59c10fa2"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/82/3b/64d4899d73f91ba49a8c18a8ff3f0ea8f1c1d75481760df8c68ef5235bf5/rich-15.0.0-py3-none-any.whl", using: :nounzip
    sha256 "33bd4ef74232fb73fe9279a257718407f169c09b78a87ad3d296f548e27de0bb"
  end

  resource "rpds-py" do
    url "https://files.pythonhosted.org/packages/a7/db/11931315c30431b1371761808358e77620365b7906f3cd804ce7586ee596/rpds_py-2026.12.2-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "e3ed3e61f29b8f22d91e800cf27b775dfe6069462a86bb5a4121c8ff0a6ee751"
  end

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/ef/55/6dc6d6bb953bdfc52519a0059592c52b6e3b8ad51cf8256dffceb55b0610/setuptools-84.2.1-py3-none-any.whl", using: :nounzip
    sha256 "ca140b45d5325a9478f880e351484f62fef15f336462e449ca0c03c873d589c2"
  end

  resource "shellingham" do
    url "https://files.pythonhosted.org/packages/e0/f9/0595336914c5619e5f28a1fb793285925a8cd4b432c9da0a987836c7f822/shellingham-1.5.4-py2.py3-none-any.whl", using: :nounzip
    sha256 "7ecfff8f2fd72616f7481040475a65b2bf8af90a56c89140852d1120324e8686"
  end

  resource "smart-open" do
    url "https://files.pythonhosted.org/packages/2e/c8/d06484eb551dfe191254db1d29649c09d68ed85138e797c0ea0606683eb7/smart_open-10.1.0-py3-none-any.whl", using: :nounzip
    sha256 "7a264667e66cf0f81b58c20541b79934018c5eb6044d9cef0a2fee619e6a7eb5"
  end

  resource "spacy" do
    url "https://files.pythonhosted.org/packages/15/cd/6f081a810c67083cc2f006ac18b8388987c5a9ee8443a3c34702779da505/spacy-3.8.21-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "bdb201e45f4d75ef83da5288a85558c3952e22da0848702b60ef0905610b9912"
  end

  resource "spacy-legacy" do
    url "https://files.pythonhosted.org/packages/c3/55/12e842c70ff8828e34e543a2c7176dac4da006ca6901c9e8b43efab8bc6b/spacy_legacy-3.0.12-py2.py3-none-any.whl", using: :nounzip
    sha256 "476e3bd0d05f8c339ed60f40986c07387c0a71479245d6d0f4298dbd52cda55f"
  end

  resource "spacy-loggers" do
    url "https://files.pythonhosted.org/packages/33/78/d1a1a026ef3af911159398c939b1509d5c36fe524c7b644f34a5146c4e16/spacy_loggers-1.0.5-py3-none-any.whl", using: :nounzip
    sha256 "196284c9c446cc0cdb944005384270d775fdeaf4f494d8e269466cfa497ef645"
  end

  resource "srsly" do
    url "https://files.pythonhosted.org/packages/d5/33/60c9ca29ed88e40865443256520cd53d73513d81173e125b9b2ff527e2df/srsly-2.5.6-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "bf1a58f3f5cb4b0ec2851d3cc77ed513c6a0ffd9d21defd8105605654f1fe7bc"
  end

  resource "sse-starlette" do
    url "https://files.pythonhosted.org/packages/19/85/a2172fa76f52ed61a6d81b7a9e4762f4d0de4fc1bbcb01d3950d0dacea99/sse_starlette-5.0.0-py3-none-any.whl", using: :nounzip
    sha256 "b661fdea3bca44a2f5e3c0bfdcdab74437ae2562351e65dd14322acbe27608fd"
  end

  resource "starlette" do
    url "https://files.pythonhosted.org/packages/4f/c5/fe416a5a1e7666ad242bfe3fc875a3e0bc41636d0dbe55392ea6cabdda36/starlette-1.11.2-py3-none-any.whl", using: :nounzip
    sha256 "90b90d0111f9dee1411d613b4a57efb31e6cd8c3f506efddd5f7b15dd32e1aa1"
  end

  resource "structlog" do
    url "https://files.pythonhosted.org/packages/a9/18/489c97b834dfff9cf2fc2507cede4bcd4b11e67f84bc462acd1992496f86/structlog-26.1.0-py3-none-any.whl", using: :nounzip
    sha256 "e081a26d6c373e6d201eca24eede26d8ffab07f88f477822e679183428d3d91e"
  end

  resource "thinc" do
    url "https://files.pythonhosted.org/packages/da/fb/207f5e3edc2c5abe6c5237e301d30a97c6bd81bc4e9674f97107c1a4e0f6/thinc-10.0.0-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "598248bf1f220f7791de83f7820e51bc90406cbde8343e45b06b434be93a4f5d"
  end

  resource "tldextract" do
    url "https://files.pythonhosted.org/packages/b8/e0/d5760e222a7e3f3aec7ef59f6dff952af27d09ec168bcca50751d9698151/tldextract-5.4.0-py3-none-any.whl", using: :nounzip
    sha256 "7f02aed30bd3b6ad5717192eb859a39b20aafc7caf3917d9cf6cb00a58efb34f"
  end

  resource "tqdm" do
    url "https://files.pythonhosted.org/packages/62/3b/1be88874b4a3ba59026e1eb28bf3a1e9b56641162e86cbfd38baeb3282d9/tqdm-4.70.2-py3-none-any.whl", using: :nounzip
    sha256 "5420da0446299e28e4ffacbf567e78f76c304202c830ce2d8333284137ec592e"
  end

  resource "truststore" do
    url "https://files.pythonhosted.org/packages/51/e9/3a7820be2bb0fe53b6bc9c3be26d3d1158004e4c3ab953aa6840b955b1e9/truststore-0.10.5-py3-none-any.whl", using: :nounzip
    sha256 "9aaaedaefaf06d8b206278cf8b5012bc897f485a874503501e12d776df78951c"
  end

  resource "typer" do
    url "https://files.pythonhosted.org/packages/8f/1a/2e6a4175e32b1761f722d58d0cabcf3120ba4b6f36d83600d93c67a299d8/typer-0.30.1-py3-none-any.whl", using: :nounzip
    sha256 "598887a1a4367d0d2ff3d94006e35a60acd410a6911c63d1df4250e70391b0bd"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl", using: :nounzip
    sha256 "481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8"
  end

  resource "typing-inspection" do
    url "https://files.pythonhosted.org/packages/de/0c/ea2544850a7c135e15033a5c7a8e7211136184b7ae63e2239d557c2b3019/typing_inspection-0.4.5-py3-none-any.whl", using: :nounzip
    sha256 "bc210535442b39e1bf2805e0c7a17dfd6a4ace760c84c7f7d16245d23a6b1c39"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/2a/6c/4df62db7d535c9b55abf7dfc92f86f15234eb82f7f45ce9ffc2be9f70743/urllib3-2.8.1-py3-none-any.whl", using: :nounzip
    sha256 "12e17a1ecf5a4b92c85b50e43c624b039033bf0ffadb98f77cd8e53fa57b0435"
  end

  resource "uvicorn" do
    url "https://files.pythonhosted.org/packages/0c/91/6f86d2781c752382f77f9b7f1dbbbaafd5172e9cc7b36a9804f99a0d9007/uvicorn-0.58.0-py3-none-any.whl", using: :nounzip
    sha256 "438461e63406d4d7688c70cfe5b83ac9bbb3dae0554e653fe4d154c64665603e"
  end

  resource "uvloop" do
    url "https://files.pythonhosted.org/packages/f1/d7/785954eddf3bec5280146c786212ca96040fcb623fb8198471353b2f8281/uvloop-0.24.0-cp313-cp313-macosx_10_13_universal2.whl", using: :nounzip
    sha256 "380c4f1620b35e8eeae9b26823ba7cae85c1831b1ddd316689fd696df3c4dd82"
  end

  resource "wasabi" do
    url "https://files.pythonhosted.org/packages/06/7c/34330a89da55610daa5f245ddce5aab81244321101614751e7537f125133/wasabi-1.1.3-py3-none-any.whl", using: :nounzip
    sha256 "f76e16e8f7e79f8c4c8be49b4024ac725713ab10cd7f19350ad18a8e3f71728c"
  end

  resource "watchfiles" do
    url "https://files.pythonhosted.org/packages/c7/8a/894799b485fe9473ad10422a0d9668e53fb78e3a2b5cc6061159572844ad/watchfiles-1.3.0-cp310-abi3-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "bbc1198edfdc90fda0600f825aa94150f428dfcbf8138746f55998e0e660d64c"
  end

  resource "weasel" do
    url "https://files.pythonhosted.org/packages/1a/33/6ef38da43061db1645f87cfaef12989b75a01f1fb7bae65d891706a36e53/weasel-1.1.0-py3-none-any.whl", using: :nounzip
    sha256 "032e1df5a2d017689bbf1bc8e39cb33b521ea6eabf1f4c324ed02fcd961da884"
  end

  resource "websockets" do
    url "https://files.pythonhosted.org/packages/b3/65/098fd4d221d691395492fcba88c895dde19a51d371b06b8d0be71d3f781b/websockets-17.4-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "74e46409666c358b93fce0d8c6f4cb107d8dd7cba1302a38d49adf6fa8193c7e"
  end

  resource "wrapt" do
    url "https://files.pythonhosted.org/packages/e9/8b/2fb9b2522b7e1e7534a72fec0040bbf3d273129ec0a98316e7d37b09aa35/wrapt-2.5.2-cp313-cp313-macosx_11_0_arm64.whl", using: :nounzip
    sha256 "269321b17467a10997cc6e14793bf1816e6ce488f9711c74b72552466d206739"
  end

  resource "xds-protos" do
    url "https://files.pythonhosted.org/packages/5f/ad/e9effa260001c270a7f8ec34a123b686fdc0cb8b6a25ababefec7640f292/xds_protos-1.86.0-py3-none-any.whl", using: :nounzip
    sha256 "6460786c8370a04f84945488821a1d2365f02596b0f556825b83d6bb3092c962"
  end

  def install
    virtualenv_create(libexec, "python3.13", system_site_packages: false)
    resources.each { |resource| resource.stage buildpath }
    system "python3.13", "-m", "pip", "--python=#{libexec}/bin/python", "install",
           *std_pip_args(prefix: false), "--no-index", *buildpath.glob("*.whl")
    system "python3.13", "-m", "pip", "--python=#{libexec}/bin/python", "check"
    bin.install_symlink libexec/"bin/lightnow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lightnow --version")
    assert_match "gateway", shell_output("#{bin}/lightnow gateway --help")
    refute_path_exists bin/"lightnow-proxy"
  end
end
