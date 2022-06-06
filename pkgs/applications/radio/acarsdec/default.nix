{ lib
, stdenv
, fetchFromGitHub
, pkg-config
, cmake
, libusb
, rtl-sdr
}:

stdenv.mkDerivation rec {
  pname = "acarsdec";
  version = "20220606";

  src = fetchFromGitHub {
    owner = "TLeconte";
    repo = pname;
    rev = "29daa8f7355948fe2f4a38a26de6a1bbf9bf1d00";
    sha256 = "sha256-4X+Z24AEQaI1bgrm6jNHa3DlndKUsObTJnVcYJ9f9k4=";
  };

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    cmake
    rtl-sdr
    libusb
  ];

  meta = with lib; {
    description = "ACARS SDR decoder";
    homepage = "https://github.com/TLeconte/acarsdec";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
    maintainers = with maintainers; [ greizgh ];
  };
}
