import TenInc00
import TenInc01
import TenInc02
import TenInc03
import TenInc04
import TenInc05
import TenInc06
import TenInc07
import TenInc08
import TenInc09
import TenInc10
import TenInc11
import TenInc12
import TenInc13
import TenInc14
namespace Erdos778.Ten
open OMA.S_erdos_778
set_option maxRecDepth 10000
set_option maxHeartbeats 0
theorem numbered_incidence : ∀ (c : CI) (i : EI), (fourMask c).testBit i.val = true ↔
    numberedEdge i ∈ cliqueEdges (numberedFour c) := by
  intro c
  fin_cases c
  · exact numbered_incidence_0
  · exact numbered_incidence_1
  · exact numbered_incidence_2
  · exact numbered_incidence_3
  · exact numbered_incidence_4
  · exact numbered_incidence_5
  · exact numbered_incidence_6
  · exact numbered_incidence_7
  · exact numbered_incidence_8
  · exact numbered_incidence_9
  · exact numbered_incidence_10
  · exact numbered_incidence_11
  · exact numbered_incidence_12
  · exact numbered_incidence_13
  · exact numbered_incidence_14
  · exact numbered_incidence_15
  · exact numbered_incidence_16
  · exact numbered_incidence_17
  · exact numbered_incidence_18
  · exact numbered_incidence_19
  · exact numbered_incidence_20
  · exact numbered_incidence_21
  · exact numbered_incidence_22
  · exact numbered_incidence_23
  · exact numbered_incidence_24
  · exact numbered_incidence_25
  · exact numbered_incidence_26
  · exact numbered_incidence_27
  · exact numbered_incidence_28
  · exact numbered_incidence_29
  · exact numbered_incidence_30
  · exact numbered_incidence_31
  · exact numbered_incidence_32
  · exact numbered_incidence_33
  · exact numbered_incidence_34
  · exact numbered_incidence_35
  · exact numbered_incidence_36
  · exact numbered_incidence_37
  · exact numbered_incidence_38
  · exact numbered_incidence_39
  · exact numbered_incidence_40
  · exact numbered_incidence_41
  · exact numbered_incidence_42
  · exact numbered_incidence_43
  · exact numbered_incidence_44
  · exact numbered_incidence_45
  · exact numbered_incidence_46
  · exact numbered_incidence_47
  · exact numbered_incidence_48
  · exact numbered_incidence_49
  · exact numbered_incidence_50
  · exact numbered_incidence_51
  · exact numbered_incidence_52
  · exact numbered_incidence_53
  · exact numbered_incidence_54
  · exact numbered_incidence_55
  · exact numbered_incidence_56
  · exact numbered_incidence_57
  · exact numbered_incidence_58
  · exact numbered_incidence_59
  · exact numbered_incidence_60
  · exact numbered_incidence_61
  · exact numbered_incidence_62
  · exact numbered_incidence_63
  · exact numbered_incidence_64
  · exact numbered_incidence_65
  · exact numbered_incidence_66
  · exact numbered_incidence_67
  · exact numbered_incidence_68
  · exact numbered_incidence_69
  · exact numbered_incidence_70
  · exact numbered_incidence_71
  · exact numbered_incidence_72
  · exact numbered_incidence_73
  · exact numbered_incidence_74
  · exact numbered_incidence_75
  · exact numbered_incidence_76
  · exact numbered_incidence_77
  · exact numbered_incidence_78
  · exact numbered_incidence_79
  · exact numbered_incidence_80
  · exact numbered_incidence_81
  · exact numbered_incidence_82
  · exact numbered_incidence_83
  · exact numbered_incidence_84
  · exact numbered_incidence_85
  · exact numbered_incidence_86
  · exact numbered_incidence_87
  · exact numbered_incidence_88
  · exact numbered_incidence_89
  · exact numbered_incidence_90
  · exact numbered_incidence_91
  · exact numbered_incidence_92
  · exact numbered_incidence_93
  · exact numbered_incidence_94
  · exact numbered_incidence_95
  · exact numbered_incidence_96
  · exact numbered_incidence_97
  · exact numbered_incidence_98
  · exact numbered_incidence_99
  · exact numbered_incidence_100
  · exact numbered_incidence_101
  · exact numbered_incidence_102
  · exact numbered_incidence_103
  · exact numbered_incidence_104
  · exact numbered_incidence_105
  · exact numbered_incidence_106
  · exact numbered_incidence_107
  · exact numbered_incidence_108
  · exact numbered_incidence_109
  · exact numbered_incidence_110
  · exact numbered_incidence_111
  · exact numbered_incidence_112
  · exact numbered_incidence_113
  · exact numbered_incidence_114
  · exact numbered_incidence_115
  · exact numbered_incidence_116
  · exact numbered_incidence_117
  · exact numbered_incidence_118
  · exact numbered_incidence_119
  · exact numbered_incidence_120
  · exact numbered_incidence_121
  · exact numbered_incidence_122
  · exact numbered_incidence_123
  · exact numbered_incidence_124
  · exact numbered_incidence_125
  · exact numbered_incidence_126
  · exact numbered_incidence_127
  · exact numbered_incidence_128
  · exact numbered_incidence_129
  · exact numbered_incidence_130
  · exact numbered_incidence_131
  · exact numbered_incidence_132
  · exact numbered_incidence_133
  · exact numbered_incidence_134
  · exact numbered_incidence_135
  · exact numbered_incidence_136
  · exact numbered_incidence_137
  · exact numbered_incidence_138
  · exact numbered_incidence_139
  · exact numbered_incidence_140
  · exact numbered_incidence_141
  · exact numbered_incidence_142
  · exact numbered_incidence_143
  · exact numbered_incidence_144
  · exact numbered_incidence_145
  · exact numbered_incidence_146
  · exact numbered_incidence_147
  · exact numbered_incidence_148
  · exact numbered_incidence_149
  · exact numbered_incidence_150
  · exact numbered_incidence_151
  · exact numbered_incidence_152
  · exact numbered_incidence_153
  · exact numbered_incidence_154
  · exact numbered_incidence_155
  · exact numbered_incidence_156
  · exact numbered_incidence_157
  · exact numbered_incidence_158
  · exact numbered_incidence_159
  · exact numbered_incidence_160
  · exact numbered_incidence_161
  · exact numbered_incidence_162
  · exact numbered_incidence_163
  · exact numbered_incidence_164
  · exact numbered_incidence_165
  · exact numbered_incidence_166
  · exact numbered_incidence_167
  · exact numbered_incidence_168
  · exact numbered_incidence_169
  · exact numbered_incidence_170
  · exact numbered_incidence_171
  · exact numbered_incidence_172
  · exact numbered_incidence_173
  · exact numbered_incidence_174
  · exact numbered_incidence_175
  · exact numbered_incidence_176
  · exact numbered_incidence_177
  · exact numbered_incidence_178
  · exact numbered_incidence_179
  · exact numbered_incidence_180
  · exact numbered_incidence_181
  · exact numbered_incidence_182
  · exact numbered_incidence_183
  · exact numbered_incidence_184
  · exact numbered_incidence_185
  · exact numbered_incidence_186
  · exact numbered_incidence_187
  · exact numbered_incidence_188
  · exact numbered_incidence_189
  · exact numbered_incidence_190
  · exact numbered_incidence_191
  · exact numbered_incidence_192
  · exact numbered_incidence_193
  · exact numbered_incidence_194
  · exact numbered_incidence_195
  · exact numbered_incidence_196
  · exact numbered_incidence_197
  · exact numbered_incidence_198
  · exact numbered_incidence_199
  · exact numbered_incidence_200
  · exact numbered_incidence_201
  · exact numbered_incidence_202
  · exact numbered_incidence_203
  · exact numbered_incidence_204
  · exact numbered_incidence_205
  · exact numbered_incidence_206
  · exact numbered_incidence_207
  · exact numbered_incidence_208
  · exact numbered_incidence_209


theorem list_spec : ∀ (c : CI) (i : EI), i ∈ listed c ↔
    numberedEdge i ∈ cliqueEdges (numberedFour c) := by
  intro c
  fin_cases c
  · exact list_spec_0
  · exact list_spec_1
  · exact list_spec_2
  · exact list_spec_3
  · exact list_spec_4
  · exact list_spec_5
  · exact list_spec_6
  · exact list_spec_7
  · exact list_spec_8
  · exact list_spec_9
  · exact list_spec_10
  · exact list_spec_11
  · exact list_spec_12
  · exact list_spec_13
  · exact list_spec_14
  · exact list_spec_15
  · exact list_spec_16
  · exact list_spec_17
  · exact list_spec_18
  · exact list_spec_19
  · exact list_spec_20
  · exact list_spec_21
  · exact list_spec_22
  · exact list_spec_23
  · exact list_spec_24
  · exact list_spec_25
  · exact list_spec_26
  · exact list_spec_27
  · exact list_spec_28
  · exact list_spec_29
  · exact list_spec_30
  · exact list_spec_31
  · exact list_spec_32
  · exact list_spec_33
  · exact list_spec_34
  · exact list_spec_35
  · exact list_spec_36
  · exact list_spec_37
  · exact list_spec_38
  · exact list_spec_39
  · exact list_spec_40
  · exact list_spec_41
  · exact list_spec_42
  · exact list_spec_43
  · exact list_spec_44
  · exact list_spec_45
  · exact list_spec_46
  · exact list_spec_47
  · exact list_spec_48
  · exact list_spec_49
  · exact list_spec_50
  · exact list_spec_51
  · exact list_spec_52
  · exact list_spec_53
  · exact list_spec_54
  · exact list_spec_55
  · exact list_spec_56
  · exact list_spec_57
  · exact list_spec_58
  · exact list_spec_59
  · exact list_spec_60
  · exact list_spec_61
  · exact list_spec_62
  · exact list_spec_63
  · exact list_spec_64
  · exact list_spec_65
  · exact list_spec_66
  · exact list_spec_67
  · exact list_spec_68
  · exact list_spec_69
  · exact list_spec_70
  · exact list_spec_71
  · exact list_spec_72
  · exact list_spec_73
  · exact list_spec_74
  · exact list_spec_75
  · exact list_spec_76
  · exact list_spec_77
  · exact list_spec_78
  · exact list_spec_79
  · exact list_spec_80
  · exact list_spec_81
  · exact list_spec_82
  · exact list_spec_83
  · exact list_spec_84
  · exact list_spec_85
  · exact list_spec_86
  · exact list_spec_87
  · exact list_spec_88
  · exact list_spec_89
  · exact list_spec_90
  · exact list_spec_91
  · exact list_spec_92
  · exact list_spec_93
  · exact list_spec_94
  · exact list_spec_95
  · exact list_spec_96
  · exact list_spec_97
  · exact list_spec_98
  · exact list_spec_99
  · exact list_spec_100
  · exact list_spec_101
  · exact list_spec_102
  · exact list_spec_103
  · exact list_spec_104
  · exact list_spec_105
  · exact list_spec_106
  · exact list_spec_107
  · exact list_spec_108
  · exact list_spec_109
  · exact list_spec_110
  · exact list_spec_111
  · exact list_spec_112
  · exact list_spec_113
  · exact list_spec_114
  · exact list_spec_115
  · exact list_spec_116
  · exact list_spec_117
  · exact list_spec_118
  · exact list_spec_119
  · exact list_spec_120
  · exact list_spec_121
  · exact list_spec_122
  · exact list_spec_123
  · exact list_spec_124
  · exact list_spec_125
  · exact list_spec_126
  · exact list_spec_127
  · exact list_spec_128
  · exact list_spec_129
  · exact list_spec_130
  · exact list_spec_131
  · exact list_spec_132
  · exact list_spec_133
  · exact list_spec_134
  · exact list_spec_135
  · exact list_spec_136
  · exact list_spec_137
  · exact list_spec_138
  · exact list_spec_139
  · exact list_spec_140
  · exact list_spec_141
  · exact list_spec_142
  · exact list_spec_143
  · exact list_spec_144
  · exact list_spec_145
  · exact list_spec_146
  · exact list_spec_147
  · exact list_spec_148
  · exact list_spec_149
  · exact list_spec_150
  · exact list_spec_151
  · exact list_spec_152
  · exact list_spec_153
  · exact list_spec_154
  · exact list_spec_155
  · exact list_spec_156
  · exact list_spec_157
  · exact list_spec_158
  · exact list_spec_159
  · exact list_spec_160
  · exact list_spec_161
  · exact list_spec_162
  · exact list_spec_163
  · exact list_spec_164
  · exact list_spec_165
  · exact list_spec_166
  · exact list_spec_167
  · exact list_spec_168
  · exact list_spec_169
  · exact list_spec_170
  · exact list_spec_171
  · exact list_spec_172
  · exact list_spec_173
  · exact list_spec_174
  · exact list_spec_175
  · exact list_spec_176
  · exact list_spec_177
  · exact list_spec_178
  · exact list_spec_179
  · exact list_spec_180
  · exact list_spec_181
  · exact list_spec_182
  · exact list_spec_183
  · exact list_spec_184
  · exact list_spec_185
  · exact list_spec_186
  · exact list_spec_187
  · exact list_spec_188
  · exact list_spec_189
  · exact list_spec_190
  · exact list_spec_191
  · exact list_spec_192
  · exact list_spec_193
  · exact list_spec_194
  · exact list_spec_195
  · exact list_spec_196
  · exact list_spec_197
  · exact list_spec_198
  · exact list_spec_199
  · exact list_spec_200
  · exact list_spec_201
  · exact list_spec_202
  · exact list_spec_203
  · exact list_spec_204
  · exact list_spec_205
  · exact list_spec_206
  · exact list_spec_207
  · exact list_spec_208
  · exact list_spec_209


def missing (r : Nat) (c : CI) := ((listed c).filter fun i => !(r.testBit i.val)).card

theorem missing_eq (r : Nat) (c : CI) :
    (cliqueEdges (numberedFour c) \ decode r).card = missing r c := by
  let S := (listed c).filter fun i => !(r.testBit i.val)
  have heq : cliqueEdges (numberedFour c) \ decode r = S.image numberedEdge := by
    ext e
    constructor
    · intro he
      obtain ⟨hl,hr⟩ := Finset.mem_sdiff.mp he
      obtain ⟨i,rfl⟩ := all_edges_numbered e (Finset.mem_filter.mp hl).1
      refine Finset.mem_image.mpr ⟨i,Finset.mem_filter.mpr ⟨(list_spec c i).mpr hl,?_⟩,rfl⟩
      simpa only [edge_mem_decode,Bool.not_eq_true,Bool.not_eq_true'] using hr
    · intro he
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp he
      obtain ⟨hl,hr⟩ := Finset.mem_filter.mp hi
      refine Finset.mem_sdiff.mpr ⟨(list_spec c i).mp hl,?_⟩
      simpa only [edge_mem_decode,Bool.not_eq_true,Bool.not_eq_true'] using hr
  rw [heq,Finset.card_image_of_injective _ edge_inj]
  rfl

end Erdos778.Ten
