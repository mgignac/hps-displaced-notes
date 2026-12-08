# latexmkrc for the 2021 displaced-vertex notes (also read by Overleaf).
#
# simps.tex and ap.tex refer to labels in the common note (main.tex) through
# xr-hyper (\usecommonnote in preamble.tex). That needs an up-to-date main.aux,
# so when compiling simps or ap, main.tex is compiled first.
add_cus_dep('tex', 'aux', 0, 'makeexternaldocument');
sub makeexternaldocument {
    if (!($root_filename eq $_[0])) {
        system("latexmk -cd -pdf \"$_[0]\"");
    }
}

# Glossaries / acronyms (sections/glossary.tex)
add_cus_dep('glo', 'gls', 0, 'hps_makeglossaries');
add_cus_dep('acn', 'acr', 0, 'hps_makeglossaries');
sub hps_makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    pushd $path;
    my $return = system "makeglossaries", $base_name;
    popd;
    return $return;
}
push @generated_exts, 'glo', 'gls', 'glg', 'acn', 'acr', 'alg', 'ist';
