ALTER TABLE ${semrelations.table} ADD UNIQUE KEY `uk_@{semrelations.table}`                           (${semrelations.synset1id},${semrelations.synset2id},${semrelations.lu2id},${semrelations.word2id},${semrelations.relationid});
ALTER TABLE ${semrelations.table} ADD KEY        `k_@{semrelations.table}_@{semrelations.relationid}` (${semrelations.relationid});
ALTER TABLE ${semrelations.table} ADD KEY        `k_@{semrelations.table}_@{semrelations.synset1id}`  (${semrelations.synset1id});
ALTER TABLE ${semrelations.table} ADD KEY        `k_@{semrelations.table}_@{semrelations.synset2id}`  (${semrelations.synset2id});
ALTER TABLE ${semrelations.table} ADD KEY        `k_@{semrelations.table}_@{semrelations.lu2id}`      (${semrelations.lu2id});
ALTER TABLE ${semrelations.table} ADD KEY        `k_@{semrelations.table}_@{semrelations.word2id}`    (${semrelations.word2id});
