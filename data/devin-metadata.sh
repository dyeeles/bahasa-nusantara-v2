# make a new file of all the verbs
# for some reason have to do this manually
#grep $'\tv\.\|\tvi\.\|\tvt\.' devin > devin-v
#grep $'\tadj' devin > devin-adj
#grep $'\tn\.\|\tprn' devin > devin-n
#grep $'\tadv' devin > devin-adv
#grep $'\tprp' devin > devin-prp
#grep $'\titj' devin > devin-itj

# this has to be run manually for some reason
#grep $'\tv\.\|\tvi\.\|\tvt\.\|\t\ v\.\|\t\ vi\.\|\t\ vt\.' devin > devin-v && grep $'\tadj\|\t\ adj' devin > devin-adj && grep $'\tn\.\|\tprn\|\t\ n\.\|\t\ prn' devin > devin-n && grep $'\tadv\|\t\ adv' devin > devin-adv && grep $'\tprp\|\t\ prp' devin > devin-prp && grep $'\titj\|\t\ itj' devin > devin-itj

# on that file full of verbs, remove the starting v.
sed -i 's/\tv\./\t/' devin-v
sed -i 's/\tvi\./\t/' devin-v
sed -i 's/\tvt\./\t/' devin-v
sed -i 's/\t\ v\./\t/' devin-v
sed -i 's/\t\ vi\./\t/' devin-v
sed -i 's/\t\ vt\./\t/' devin-v

sed -i 's/\tadj\./\t/' devin-adj
sed -i 's/\tadj/\t/' devin-adj
sed -i 's/\t\ adj\./\t/' devin-adj
sed -i 's/\t\ adj/\t/' devin-adj

sed -i 's/\tadv\./\t/' devin-adv
sed -i 's/\tadv/\t/' devin-adv
sed -i 's/\t\ adv\./\t/' devin-adv
sed -i 's/\t\ adv/\t/' devin-adv

sed -i 's/\tprp\./\t/' devin-prp
sed -i 's/\tprp/\t/' devin-prp
sed -i 's/\t\ prp\./\t/' devin-prp
sed -i 's/\t\ prp/\t/' devin-prp

sed -i 's/\titj\./\t/' devin-itj
sed -i 's/\titj/\t/' devin-itj
sed -i 's/\t\ itj\./\t/' devin-itj
sed -i 's/\t\ itj/\t/' devin-itj

sed -i 's/\tn\./\t/' devin-n
sed -i 's/\tn/\t/' devin-n
sed -i 's/\t\ n\./\t/' devin-n
sed -i 's/\t\ n/\t/' devin-n

# on that file full of verbs, replace the category with 'verb'
sed -i 's/\tnoun\t/\tverb\t/' devin-v
sed -i 's/\tnoun\t/\tadjective\t/' devin-adj
sed -i 's/\tnoun\t/\tadverb\t/' devin-adv
sed -i 's/\tnoun\t/\tpreposition\t/' devin-prp
sed -i 's/\tnoun\t/\tinterjection\t/' devin-itj

# join them all back together and sort alphabetically
#cat devin-n devin-v devin-adj devin-adv devin-prp devin-itj > devin-new
#sort devin-new

# clean up
#rm devin-v
#rm devin-n
#rm devin-itj
#rm devin-prp
#rm devin-adj
#rm devin-adv

# make file of leftovers
#grep -v $'\tv\.\|\tvi\.\|\tvt\.\|\t\ v\.\|\tn\.\|\t\ n\.\|\titj\|\t\ itj\|\tadj\|\t\ adj\|\tprn\|\t\ prn\|\tadv\|\t\ adv\|\tprp\|\t\ prp' devin > devin-leftovers

# everything else
#grep -v $'\tv\.\|\tvi\.\|\tvt\.\|\t\ v\.\|\tn\.\|\t\ n\.\|\titj\|\t\ itj\|\tadj\|\t\ adj\|\tprn\|\t\ prn\|\tadv\|\t\ adv\|\tprp\|\t\ prp\|\tsee' devin
