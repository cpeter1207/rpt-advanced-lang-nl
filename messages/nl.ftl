no-links =
    .text = GEEN VERBINDINGEN
    .tts = Geen verbindingen
    .morse = GEEN VERBINDINGEN

incoming-text =
    .text = { $source } zegt: { $body }
    .tts = { $kind ->
        [node] Node { $source } zegt: { $body }
       *[callsign] { $source } zegt: { $body }
        }
    .morse = { $source } ZEGT { $body }

peer-connected-local =
    .text = { $peer } verbonden
    .tts = { $peer } verbonden
    .morse = { $peer } VERBONDEN

peer-disconnected-local =
    .text = Verbinding met { $peer } verbroken
    .tts = Verbinding met { $peer } verbroken
    .morse = { $peer } LOSGEKOPPELD

link-status =
    .text = { $count ->
        [1] LINK { $peer } { $mode ->
            [transceive] ZENDEN ONTVANGEN
            [monitor] ALLEEN LUISTEREN
           *[local] LOKAAL
        }
       *[other] { $count } LINKS { $peer } { $mode ->
            [transceive] ZENDEN ONTVANGEN
            [monitor] ALLEEN LUISTEREN
           *[local] LOKAAL
        }
    }
    .tts = { $count ->
        [1] Verbinding met { $peer }, { $mode ->
            [transceive] zenden en ontvangen
            [monitor] alleen luisteren
           *[local] lokaal
        }
       *[other] { $count } verbindingen. { $peer }, { $mode ->
            [transceive] zenden en ontvangen
            [monitor] alleen luisteren
           *[local] lokaal
        }
    }
    .morse = { $count ->
        [1] LINK { $peer } { $mode ->
            [transceive] ZENDEN ONTVANGEN
            [monitor] ALLEEN LUISTEREN
           *[local] LOKAAL
        }
       *[other] { $count } LINKS { $peer } { $mode ->
            [transceive] ZENDEN ONTVANGEN
            [monitor] ALLEEN LUISTEREN
           *[local] LOKAAL
        }
    }

last-keyed-none =
    .text = NIETS GEZONDEN
    .tts = Er heeft nog geen station gezonden
    .morse = NIETS GEZONDEN

last-keyed =
    .text = LAATSTE TX { $peer }
    .tts = Node { $peer } heeft het laatst gezonden
    .morse = LAATSTE TX { $peer }

peer-connected-third-party =
    .text = { $first } VERBONDEN MET { $second }
    .tts = { $first } verbonden met { $second }
    .morse = { $first } VERBONDEN MET { $second }

peer-disconnected-third-party =
    .text = { $first } LOS VAN { $second }
    .tts = { $first } losgekoppeld van { $second }
    .morse = { $first } LOS VAN { $second }

day-of-week =
    .text = { $day ->
        [sunday] Zondag
        [monday] Maandag
        [tuesday] Dinsdag
        [wednesday] Woensdag
        [thursday] Donderdag
        [friday] Vrijdag
        *[saturday] Zaterdag
    }
    .tts = { $day ->
        [sunday] Zondag
        [monday] Maandag
        [tuesday] Dinsdag
        [wednesday] Woensdag
        [thursday] Donderdag
        [friday] Vrijdag
        *[saturday] Zaterdag
    }
    .morse = { $day ->
        [sunday] ZONDAG
        [monday] MAANDAG
        [tuesday] DINSDAG
        [wednesday] WOENSDAG
        [thursday] DONDERDAG
        [friday] VRIJDAG
        *[saturday] ZATERDAG
    }

greeting-morning =
    .text = Goedemorgen
    .tts = Goedemorgen
    .morse = GOEDEMORGEN

greeting-afternoon =
    .text = Goedemiddag
    .tts = Goedemiddag
    .morse = GOEDEMIDDAG

greeting-evening =
    .text = Goedenavond
    .tts = Goedenavond
    .morse = GOEDENAVOND

time-announcement =
    .text = { $greeting_text }. Het is { $time }.
    .tts = { $greeting_tts }. Het is { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour ->
        [een] één
       *[other] { $hour }
    }{ $join }{ $exact_hour ->
        [yes] uur
       *[no] uur{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }en{ $join }{ $second_number ->
                [1] één{ $join }seconde
               *[other] { $second }{ $join }seconden
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] { $hour ->
            [twaalf] 's nachts
            [een] 's nachts
            [twee] 's nachts
            [drie] 's nachts
            [vier] 's nachts
           *[other] 's ochtends
        }
       *[pm] { $hour ->
            [zes] 's avonds
            [zeven] 's avonds
            [acht] 's avonds
            [negen] 's avonds
            [tien] 's avonds
            [elf] 's avonds
           *[other] 's middags
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }{ $join }{ $exact_hour ->
        [yes] uur
       *[no] uur{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }en{ $join }{ $second_number ->
                [1] één{ $join }seconde
               *[other] { $second }{ $join }seconden
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = nul{ $join }{ $number ->
        [0] nul
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] nul
        [1] een
        [2] twee
        [3] drie
        [4] vier
        [5] vijf
        [6] zes
        [7] zeven
        [8] acht
        [9] negen
        [10] tien
        [11] elf
        [12] twaalf
        [13] dertien
        [14] veertien
        [15] vijftien
        [16] zestien
        [17] zeventien
        [18] achttien
        [19] negentien
        [20] twintig
        [21] eenentwintig
        [22] tweeëntwintig
        [23] drieëntwintig
        [24] vierentwintig
        [25] vijfentwintig
        [26] zesentwintig
        [27] zevenentwintig
        [28] achtentwintig
        [29] negenentwintig
        [30] dertig
        [31] eenendertig
        [32] tweeëndertig
        [33] drieëndertig
        [34] vierendertig
        [35] vijfendertig
        [36] zesendertig
        [37] zevenendertig
        [38] achtendertig
        [39] negenendertig
        [40] veertig
        [41] eenenveertig
        [42] tweeënveertig
        [43] drieënveertig
        [44] vierenveertig
        [45] vijfenveertig
        [46] zesenveertig
        [47] zevenenveertig
        [48] achtenveertig
        [49] negenenveertig
        [50] vijftig
        [51] eenenvijftig
        [52] tweeënvijftig
        [53] drieënvijftig
        [54] vierenvijftig
        [55] vijfenvijftig
        [56] zesenvijftig
        [57] zevenenvijftig
        [58] achtenvijftig
        [59] negenenvijftig
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = Node,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Het is { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatuur: { $temperature }
    .tts = De temperatuur is { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } niet beschikbaar
    .tts = { $label } is niet beschikbaar.
    .morse = { $label } NIET BESCHIKBAAR

site-query-unavailable =
    .text = Gevraagde meting niet beschikbaar
    .tts = De gevraagde meting is niet beschikbaar.
    .morse = METING NIET BESCHIKBAAR

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } actief
    .tts = { $label } is actief.
    .morse = { $label } ACTIEF

site-input-inactive =
    .text = { $label } inactief
    .tts = { $label } is inactief.
    .morse = { $label } INACTIEF

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampère
    .tts = ampère
    .morse = A

site-unit-celsius =
    .text = graden Celsius
    .tts = graden Celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = omw/min
    .tts = omwentelingen per minuut
    .morse = omw/min

site-unit-percent =
    .text = procent
    .tts = procent
    .morse = PROCENT

loop-rejected =
    .text = Verbinding met node { $node } geweigerd: zou een lus vormen
    .tts = Verbinding met { $node } geweigerd om een verbindingslus te voorkomen.
    .morse = LINK MET { $node } GEWEIGERD LUS

remote-command-unsupported =
    .text = Node { $node } ondersteunt geen opdrachten op afstand
    .tts = { $node } ondersteunt geen opdrachten op afstand.
    .morse = Node { $node } ondersteunt geen opdrachten op afstand

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODE { $node } { $callsign }
       *[node] NODE { $node }
    }

priority-group-selected =
    .text = { $group }: node { $peer } verbonden
    .tts = { $group }. { $peer } verbonden.
    .morse = { $group } NODE { $peer } VERBONDEN

priority-group-unavailable =
    .text = { $group } NIET BESCHIKBAAR
    .tts = { $group } is niet beschikbaar.
    .morse = { $group } NIET BESCHIKBAAR

scheduled-link-change =
    .text = { $direction ->
        [connect] Verbinding met { $target } over { $time_remaining }
       *[disconnect] Verbinding met { $target } wordt over { $time_remaining } verbroken
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] LINK MET { $target } OVER { $time_remaining }
       *[disconnect] LINK LOS VAN { $target } OVER { $time_remaining }
        }

repeater-timed-out =
    .text = De zendtijdlimiet van de repeater is bereikt na { $duration }.
    .tts = De zendtijdlimiet van de repeater is bereikt na { $duration }.
    .morse = ZENDTIJD VERSTREKEN NA { $duration }

repeater-timeout-cleared =
    .text = De zendtijdlimiet van de repeater is teruggezet.
    .tts = De zendtijdlimiet van de repeater is teruggezet.
    .morse = ZENDTIJD GERESET

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } maand
           *[other] { $count } maanden
            }
        [week] { $count ->
            [one] { $count } week
           *[other] { $count } weken
            }
        [day] { $count ->
            [one] { $count } dag
           *[other] { $count } dagen
            }
        [hour] { $count ->
            [one] { $count } uur
           *[other] { $count } uur
            }
        [minute] { $count ->
            [one] { $count } minuut
           *[other] { $count } minuten
            }
       *[second] { $count ->
            [one] { $count } seconde
           *[other] { $count } seconden
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] MND
        [week] WK
        [day] D
        [hour] H
        [minute] MIN
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } en { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Piekniveau { $peak_dbfs } dBFS. RMS-niveau { $rms_dbfs } dBFS.
    .tts = Piekniveau { $peak_dbfs } dBFS. RMS-niveau { $rms_dbfs } dBFS.
    .morse = PIEK { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = geen cijfers
    .tts = geen cijfers
    .morse = GEEN CIJFERS
pad-test-overflow =
    .text = te veel cijfers
    .tts = te veel cijfers
    .morse = TE VEEL CIJFERS
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] sterretje
        [pound] hekje
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] STER
        [pound] HEKJE
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Opdracht voor de externe radio uitgevoerd.
    .morse = EXTERN OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] De externe radio is bezet. Probeer het opnieuw.
        [stopped] De externe radio is niet beschikbaar.
        [stale_source] Opdracht voor de externe radio geannuleerd.
       *[rejected] Opdracht voor de externe radio mislukt. Fout { $code }.
        }
    .morse = EXTERN { $reason ->
        [busy] BEZET
        [stopped] STOP
        [stale_source] ANN
       *[rejected] FOUT { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] milliwatt
        [3] D C S
        [4] decibel
        [5] woorden per minuut
        [6] verhouding
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] VERH
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Ontvangstfrequentie
        [2] Zendfrequentie
        [3] Modus
        [4] Doorlaatbandbreedte
        [5] Ontvangst-V F O
        [6] Zend-V F O
        [7] Split
        [8] Repeateroffset
        [9] Fijnafstemming ontvangst
        [10] Fijnafstemming zenden
        [11] Zendvermogen
        [12] C T C S S zenden
        [13] C T C S S ontvangen
        [14] D C S zenden
        [15] D C S ontvangen
        [16] C T C S S coderen
        [17] C T C S S decoderen
        [20] Zendtoets
        [21] Draaggolfdetectie
        [100] Audioversterking
        [101] Hoogfrequentversterking
        [102] Microfoonversterking
        [103] Squelch
        [104] Compressie
        [105] Automatische versterkingsregeling
        [106] Middenfrequentverschuiving
        [107] Voorversterker
        [108] Verzwakker
        [109] Ruisonderdrukking
        [110] Notchfilter
        [111] Seinsnelheid
        [200] Antenne
        [300] Pulsonderdrukker
        [301] Ruisonderdrukking actief
        [302] Automatisch notchfilter
        [303] Handmatig notchfilter
        [304] Compressor actief
        [305] Antennetuner actief
        [306] Meeluisteren
        [307] Fijnafstemming ontvangst actief
        [308] Fijnafstemming zenden actief
        [400] Bron voor codering
        [401] Signaalbron voor decodering
        [402] Programmeerbron voor decodering
        [403] D C S zenden geïnverteerd
        [404] D C S ontvangen geïnverteerd
       *[other] Instelling { $selector }
        }
    .morse = INST { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Gevraagde instellingen.
        [applied] Toegepaste instellingen.
        [observed] Uitgelezen instellingen.
       *[memory] Geheugeninstellingen.
        } { $available ->
        [0] Niet beschikbaar.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] GEVR
        [applied] TOEG
        [observed] UITG
       *[memory] GEH
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Ontvangstfrequentie in hertz
        [tx_hz] Zendfrequentie in hertz
        [mode] Modus
        [bandwidth_hz] Doorlaatbandbreedte in hertz
        [rx_vfo] Ontvangst-V F O
        [tx_vfo] Zend-V F O
        [split] Split actief
        [offset_hz] Offset in hertz
        [rit_hz] Ontvangstfijnafstemming in hertz
        [rit_enabled] Fijnafstemming ontvangst actief
        [xit_hz] Zendfijnafstemming in hertz
        [xit_enabled] Fijnafstemming zenden actief
        [power_mw] Vermogen in milliwatt
        [channel] Kanaal
        [encode_source] Encoderbron
        [encode_control_source] Besturingsbron van de encoder
        [encode_enabled] Encoder actief
        [encode_ctcss_tenths_hz] C T C S S-codeerfrequentie in hertz
        [encode_dcs_bits] D C S-encodeercode
        [encode_inverted] Codering geïnverteerd
        [decode_source] Decoderbron
        [decode_control_source] Besturingsbron van de decoder
        [decode_enabled] Decoder actief
        [decode_ctcss_tenths_hz] C T C S S-decodeerfrequentie in hertz
        [decode_dcs_bits] D C S-decodeercode
        [decode_inverted] Decodering geïnverteerd
        [tx_inhibited] Zenden geblokkeerd
        [receive_permitted] Ontvangst toegestaan
        [serviced_ptt] Uitgevoerde zendtoetsstatus
        [running] Scannen actief
        [paused] Scannen gepauzeerd
        [list] Scanlijst
        [activity_hold] Scan wacht bij activiteit
        [direction] Scanrichting
        [priority] Prioriteitsgeheugen
        [failed_memory] Mislukte geheugenpositie
        [last_error] Laatste scanfout
        [deadline_ms] Tijd tot volgende actie in milliseconden
        [skipped] Overgeslagen posities
        [dwell_ms] Verblijftijd in milliseconden
        [resume_delay_ms] Hervattingsvertraging in milliseconden
       *[memory] Huidige geheugenpositie
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] GEH
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Bovenste zijband
            [4] Onderste zijband
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P van de controller
            [2] Extern
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P van de controller
            [2] Extern
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] niet beschikbaar
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Geheugen
       *[scans] Scanlijst
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] GEH
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, code { $selector }. Lezen { $read }, schrijven { $write }. { $minimum } tot { $maximum } { remote-unit.tts }, { $places } decimalen.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Code { $selector }, keuze { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Geen verdere { $catalog ->
        [capabilities] instellingen
        [memories] geheugenposities
       *[scans] scanlijsten
        }.
    .morse = EINDE { $catalog ->
        [capabilities] SET
        [memories] GEH
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Opdrachtmacro gestopt
    .tts = Opdrachtmacro gestopt
    .morse = MACRO GESTOPT

phone-authentication =
    .text = { $state ->
        [login] Voer het mailboxnummer in, gevolgd door het hekje
        [password] Voer het wachtwoord in, gevolgd door het hekje
        [authenticated] Aanmelding gelukt
        [unavailable] Gevraagde bewerking niet beschikbaar
        [failed] Opdracht mislukt
       *[retry] Aanmelden mislukt. Voer uw mailboxnummer in, gevolgd door het hekje.
        }
    .tts = { $state ->
        [login] Voer uw mailboxnummer in, gevolgd door het hekje
        [password] Voer uw toegangscode in, gevolgd door het hekje
        [authenticated] Aanmelding gelukt
        [unavailable] Gevraagde bewerking niet beschikbaar
        [failed] Opdracht mislukt
       *[retry] Aanmelden mislukt. Voer uw mailboxnummer in, gevolgd door het hekje.
        }
    .morse = { $state ->
        [login] MAILBOX HEKJE
        [password] WACHTWOORD HEKJE
        [authenticated] AANGEMELD
        [unavailable] BEWERKING NIET BESCHIKBAAR
        [failed] OPDRACHT MISLUKT
       *[retry] AANMELDEN MISLUKT MAILBOX HEKJE
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Gevraagde bewerking niet beschikbaar
        [muted] Geluid gedempt
        [unmuted] Geluid hersteld
        [failed] Opdracht mislukt
       *[completed] Opdracht uitgevoerd
        }
    .morse = { $result ->
        [unavailable] BEWERKING NIET BESCHIKBAAR
        [muted] GELUID UIT
        [unmuted] GELUID AAN
        [failed] OPDRACHT MISLUKT
       *[completed] OPDRACHT OK
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] De lijn is bezet.
        [unanswered] De oproep is niet beantwoord.
        [declined] De oproep is geweigerd.
       *[failed] De oproep kon niet worden voltooid.
        }
    .morse = OPROEP MISLUKT

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Voer uw mailboxnummer in, gevolgd door { $terminator }.
        [pin] Voer uw toegangscode in, gevolgd door { $terminator }. { voice-menu-back.tts }
        [retry] Aanmelden mislukt. Voer uw mailboxnummer in, gevolgd door { $terminator }.
        [menu] { $voice ->
                [shown] Berichten: 1. Bericht achterlaten: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefoonverbinding naar de radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Mededelingen: 4.
               *[hidden] { "" }
            } Sluit af met { $terminator }.
        [folders] Postvak in: 1. Opgeslagen: 2. { voice-menu-back.tts }
        [inbox] 1 afspelen, 2 overslaan, 3 bewaren, 4 wissen. { voice-menu-back.tts }
        [empty] Geen berichten meer. { voice-menu-back.tts }
        [destination] Mailboxnummer van de ontvanger, gevolgd door { $terminator }. { voice-menu-back.tts }
        [record-rf] Houd de zendtoets ingedrukt om op te nemen. Laat los om af te sluiten. { voice-menu-back.tts }
        [record-phone] Spreek na de piep. Druk op { $terminator } om te stoppen. { voice-menu-back.tts }
        [review] Opname klaar. 1 afspelen, 2 opnieuw opnemen, 3 { $review_action ->
                [send] verzenden
               *[save] bewaren
            }. { voice-menu-back.tts }
        [saved] Opgeslagen.
        [full] De berichtenopslag is vol.
        [interval] Voer de duur in minuten in, gevolgd door { $terminator }. { voice-menu-back.tts }
        [announcement] Nieuwe mededeling: 0. Bestaande mededelingen: 1. { voice-menu-back.tts }
       *[unavailable] Gevraagde bewerking niet beschikbaar.
        }
    .morse = { $state ->
        [mailbox] Voer uw mailboxnummer in, gevolgd door { $terminator }.
        [pin] Voer uw toegangscode in, gevolgd door { $terminator }. { voice-menu-back.morse }
        [retry] Aanmelden mislukt. Voer uw mailboxnummer in, gevolgd door { $terminator }.
        [menu] { $voice ->
                [shown] Berichten: 1. Bericht achterlaten: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefoonverbinding naar de radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Mededelingen: 4.
               *[hidden] { "" }
            } Sluit af met { $terminator }.
        [folders] Postvak in: 1. Opgeslagen: 2. { voice-menu-back.morse }
        [inbox] 1 afspelen, 2 overslaan, 3 bewaren, 4 wissen. { voice-menu-back.morse }
        [empty] Geen berichten meer. { voice-menu-back.morse }
        [destination] Mailboxnummer van de ontvanger, gevolgd door { $terminator }. { voice-menu-back.morse }
        [record-rf] Houd de zendtoets ingedrukt om op te nemen. Laat los om af te sluiten. { voice-menu-back.morse }
        [record-phone] Spreek na de piep. Druk op { $terminator } om te stoppen. { voice-menu-back.morse }
        [review] Opname klaar. 1 afspelen, 2 opnieuw opnemen, 3 { $review_action ->
                [send] verzenden
               *[save] bewaren
            }. { voice-menu-back.morse }
        [saved] Opgeslagen.
        [full] De berichtenopslag is vol.
        [interval] Voer de duur in minuten in, gevolgd door { $terminator }. { voice-menu-back.morse }
        [announcement] Nieuwe mededeling: 0. Bestaande mededelingen: 1. { voice-menu-back.morse }
       *[unavailable] Gevraagde bewerking niet beschikbaar.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Terug: toets { $back } nul, gevolgd door { $terminator }.
    .morse = Terug: toets { $back } nul, gevolgd door { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } heeft één nieuw bericht.
       *[other] { $callsign } heeft { $count } nieuwe berichten.
        }
    .morse = { $count ->
        [one] { $callsign } EEN NIEUW BERICHT
       *[other] { $callsign } { $count } NIEUWE BERICHTEN
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. Volgende: 1. Interval: 2. Opname vervangen: 3. { voice-menu-back.tts }
    .morse = { $name }. Volgende: 1. Interval: 2. Opname vervangen: 3. { voice-menu-back.morse }
