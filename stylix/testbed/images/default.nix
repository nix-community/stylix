{ runCommandLocal }: {
  dark = ./mountains.jpg;
  light =
    let
      # Create a path containing a space to test that `stylix.image` is
      # correctly quoted when used as a shell argument. We have to use a
      # directory as the parent because derivation names themselves cannot
      # contain spaces.
      directory = runCommandLocal "three-bicycles" { } ''
        mkdir "$out"
        cp ${./three-bicycles.jpg} "$out/three bicycles.jpg"
      '';
    in
    "${directory}/three bicycles.jpg";
}
