{ fetchurl, runCommandLocal }: {
  dark = fetchurl {
    name = "mountains.jpg";
    url = "https://cdn.sanity.io/images/hytow8kc/production/671e63e6b2035bd115bb0e6ab9420d9cc46e8324-3374x2000.jpg";
    hash = "sha256-qFZwKX9nlcFQ/y5nl1i3sq2BSYaCTjr8OIefjGDElFI=";
  };

  light =
    let
      image = fetchurl {
        name = "three-bicycles.jpg";
        url = "https://images.squarespace-cdn.com/content/v1/5ca087dfb10f255e7c559756/1554038552608-3PAW8R656REYWH8PTY5M/image-asset.jpeg";
        hash = "sha256-29VSQosvi2nsc3o9WWvXlkfT2mQmJZBv4iuhLRkyNJM=";
        curlOptsList = [
          "-H"
          "Accept: image/jpeg"
        ];
      };

      # Create a path containing a space to test that `stylix.image` is
      # correctly quoted when used as a shell argument. We have to use a
      # directory as the parent because derivation names themselves cannot
      # contain spaces.
      directory = runCommandLocal "three-bicycles" { } ''
        mkdir "$out"
        cp ${image} "$out/three bicycles.jpg"
      '';
    in
    "${directory}/three bicycles.jpg";
}
