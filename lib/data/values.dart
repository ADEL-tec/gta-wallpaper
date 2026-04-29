import 'dart:math';

import '../models/category_model.dart';
import '../models/image_model.dart';

class Values {
  static final imagesGTAv = [
    ImageModel(
      id: "v1",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=ZI8yWLIN6tqEOkGsB74v-0GRwD2VWSyq9l619261Sms5fvKa3C5iLdlPJBa7f2t6JJWCiyfJS6SDwIxLd-pGU0pefjC75Ea4Ji5t1qht-Az6EPws3siEasBx3hgZxo6N3HNcjwhIHIOiHFqNjax9oByqbTbM034xY7rOPAEeOc3ieDyMt6Do4LfrTTjp-ZqfbtA5XexmAg671tjV2NnIVSncxOkw-tv4qsKb2wsAiRr2ksQe89oic-xa3O8',
    ),
    ImageModel(
      id: "v2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=Bnu-6UjP4FikxsR0Y0lFYOwIp4COyNohX_T4vUZKOX1jX60s6yxs0kveExT0T7x5AQ6b9CV58LKj-92XgPI5002iHgYXsOwHUSfRVwivNEDLZ7svazypSO7ylU1o6-MeIC8sQNBEHQ0bSlBKksBEnjdPRMqiSqhRXw0_YE5Bu1jV2h5vpvgr-abGURR0XRRbmLAPOj_YC8-5-uUhc9EL8_DCc8mf_EViJX3SPxrxyHugjdhYwIEDRhH40yk',
    ),
    ImageModel(
      id: "v3",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=OiC4FNGyv5I_poQy1WVznngwhFuYelfEmH6Y82KKnqoMpBKNWpJZVZ46eGeoY8EVN4L5iaHPqLMko2_q3ViXaL-hRrXquGI2BuhtEYXYpadrrmvvTDoTCz7FcJ5mvmq6kN4t3EbmK15q-7D4FE-UEw9ySmPTaEHWfoHrF5Tc5MEt2lWE-Kc6FE0UvbtAbl-qPU05oVyCyTVFyuPqgVcPwQrVlKMkAC-Yq6gwww',
    ),
    ImageModel(
      id: "v4",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=XqYqJLDbQitD1-2AU_HROjQCULd3TjgmTywAnl-kpSYYVaovuo16xz9djnApM3mtnC38gj5RvU6EVEC_GXogj4xQCvCmPdM3_vjKaFfxVvVjP-40dGml-90WjNd8ZfL2Vc94QMjrk8Z2apubp-uhXX3_tffRlXBVhpN9JYK7G8N38XKafQ3ps9cUyGjq0ji9zDO4SOLRtYabVpsYr2_DznR-muSqLJ9j62wodw',
    ),
    ImageModel(
      id: "v5",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=UcC390vXuXIj47-OUdoFugcDoOKa23-KWRoIayP5mv9UL8OYh0dXfy1J1UQgnz1yP9HGp-X66bDdAMSNqDjrlfQf80RFXH5ImJE3l3zEykP2a696dGo-XytLMRNbsSnr6dt0WUi7mDgHZew3TRo5E6tJ4AMDn_abQiOh3jIdo88amDBNK_fY4LsZ9DZUFUs7iDok00vv7MPg8gVMwiWRNZx7SZRUh7dHFroLx6wFoTVTXCSWx6zFrDHLiKg',
    ),
    ImageModel(
      id: "v6",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=8d3-7EC-JR8jilV9-__NddiuB_AO8a0XZ0HeAHUdt58i6-a2QSnoMSs1YbOdT2V10KVFOdVmBmg0HjmImic7y6kiH3zcdU5bLJvutvWyJxuvXMcQwV5lM9zTaE_5F4kNsdgzCwqBgnAjoqHLSbjC3n6NbJNIINpQdmodtsAOlcnkXgfOuihvQuezjApGjYIx5zDoLWX6aKvqexQ-XrHN05RuamoJxMNyjAiYE6wY1y5x1lG1xMLj6dtJO0k',
    ),
    ImageModel(
      id: "v7",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=AJYchtEjO_SIdRvcoDwe63wJvj0LRLuXSMmLZGP1OZxxL3_vqfjGQUlzC5tdKfDi4lNVLjh0MCUYZQ6jkU1PrLcYWJkiIHJtW2FPqkhi0_tR3lzKXndZTr30URH7d8WEeEkFLmjPBJ9gJDmMCpfa8dApSvhfngU168t2BjF2suV6m5Nd4C_WrEKvZlFs9psItYJBhd4mhN7SGg-zBKyDa5vQZwZLaAtPvU98nv0zhanHQg_78yYst99JdiY',
    ),
    ImageModel(
      id: "v8",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=E8G6RQuQdKCtB9RpQsIeFK6L3sk9lerWRGpdvvztVktL_Xvv89gL4wS38Wj4uftkbk-yFhVeYz3OeWcVbkddl5bhpUJMwfRy7Nq_-QqWFskS61iVjLlg_-G7-iIA8tdc_cMK3sNA2MNrIk6BrbgYDgQrcmSNXY9RiZFJwwlfj62w5NR9ouk5rDr-f_1meIJ3LTsNi5qNypo9FIHNq15dBbQIL-YfgtsOJGiUZZcEJ4hoULuoTffx8cp_4yU',
    ),
    ImageModel(
      id: "v9",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=giVKR8I074gEct1MwDS9a0LgoNvvSN81_nkD4C_Bk5LIBUqK7zJZKMdsn_UYPciEGuWV0w4EEk1Vl4IbL_1KOAJzMvIXvfee2MjTiSplD3H_9bQ7qazMS5Lvnq66qnffN1CJJUgF9uqXUjQkiI5or6xmBGFEsW4wij7JaZIx_d8QVqFqsYc93XmRdc1YTjpnZf01pOOxn4Q5-5AtryJz-Op5up1ANkS1clOnvlotL5jmCErkoyCz3-MSQuo',
    ),
    ImageModel(
      id: "v10",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=veXzPOnExSySPVLnlIV0h6nfulrNZ4mycJgMtXAzmmzxswHuj8ZgJbIz8zwCRgF6ghhJCV2CEx11ZBerralhAFGdRe2e4FnXIOGCnn7wB_YR87mz-Mwh2nyY17m2PjFibAWOtAk80F6lVyEZJ8dkFNYGHw9E1m2rXgsP-v7KrT4GOYf3D28WlexVAEogHT-yKAW1IJWbHPaPe8CgEA3jnwuPqiQoqW9VcRk76DzjHNXHloR9_lvvSF45VL8',
    ),
    ImageModel(
      id: "v11",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=8pYMl91g-KwkwHwvmSRQsww4UBCR-WVa2t8zQaTHnzhV37eYRKfv7lzTnygQzPGFDgLsXllSkEAroh5kzRSOHXiljsTsPRGFatjXfbk50WakPrYRaZBVcOYeGzLBcXmstKgEe-Un9vyPH4U9odaOPwTD1tMUXpy0S4O6XwTpHGdQ7sEM4hzQl86258F1x_as94PrZ8OEky82H2nhoPpUS34bbM5Z6f7WqQ-_1bG4zBiyeSMZIc84B2eLGl8',
    ),
    ImageModel(
      id: "v12",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=0k2aGz5mD6SdIkf9DBuHyBVv1sz2-75P4YvO3qa8ag-KoACXrawXVilm_Je8jAcN-WGZ-FJVJPrG2V2wD8OuAgtIZJ0PYC3DqGH4-mfAP-JRIQPRoZL4lEePUbYwC9sK2IeV4X1GM22QUmqDcEZq9SxhuHqb1mmlFQXMEbU-2mesU4MTaxBXRvMu2zMrAdC9KmeRfu72-IJFG2HZ5zIWctiQkklOcNlTk-HdxA',
    ),
    ImageModel(
      id: "v13",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=tTw0rZluDr-2BgE-BJSR1qzWXS-PNQ176Yggkhb-jrjzVkwpsSM7gt_OpVsC4NpQ6gIySpmWgH-4TjjX-tpUWNY3O2cp8wYB-zk1QTTQ8wJbH-WjHcpCWqyPJBchReWSWd9mi-UUc2dJn2DsZu-BY120erPBCJj2dWdQj0Urgx4ondD94VRab3bOsMVulcLpUGh6mSBg4Asbsejn_9u-t_RRAzQCZ4HzkYrl2Q',
    ),
    ImageModel(
      id: "v14",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=HE9SZbEvVTl61BWknoWviNIc-uz7RgeOhhdlCdkcFT4E9mB5Rkcb94Z07yCJ_lUCMasC8-7MciMPER_kEJZpdusW11Rt8k8brIPtuatFU3OOZPX8HTAARY91xHnTzQGUP_0SbLVj3KeexonGTvaeNqseIsdAr4uFHK3s8gLKAQspc0TWX9ojJ-V3OtRNpx1w_weNQMyxrCBm6Do_wdsU8sWD-4JyAPXDEcbNqJKL0LOJKMZrcCsae6QSZ44',
    ),
    ImageModel(
      id: "v15",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=yT-PNMNOQaSLPIVhcS4e7BLY6tz-smtVjYTXsXIv6jpPQOWBynomV18DBbWwpNxO1zISM2inF8cbN8H54eWqZy-dSxiPB9WAj4OaVbv5fYj_L4V_Yxdi27EHKCWOSvYd8B3cLRmAaa45VXQ_Bbq7nP3vGluk0lp0BhkZxbkr3wwV6cIGxlAUtszvdjBx8dKvPPjscmYqt5F9aSyfRecfIG8GUe1mmSYCxG0Hk4jjB48qs7k9V6YpPiKqJ5E',
    ),
    ImageModel(
      id: "v16",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=dqVVqYMANhIePdW08Z28hUSx4vN7_-qjcUiGRKQrTU0debyi-E0LaGLTTo332ijVVcETGlSzqSPkCQA8pcI0Dxyewp-_QA6YuOReko3Xia71v2kNEgCRoJbJqpVqSqxF3HcUNEjpdG7pOHF_ZUsoorCFx1anKVXmWZBa9-NYoqIltJOWdA5HQghr1Mr0SK4U25lZpCD96XcTG56Aj9E1CIOtMp3qXd-hSOwnR08DQKIeRZPPzSmJhuy8ZSY',
    ),
    ImageModel(
      id: "v17",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=SxLlqrf_CkCDi3P5rFTRrN5eoQCMrFW4yJbUwFAxLRLD7JayEjkCX_t-u0L19AyGxaEVsF2sMONBUJJTnoRPScOXns-85u5zgKTaz-lgojVKGTZQ-0P7L2q8R_-nUPCZoc3u-_c_eAqaEA402ctKK5TKhvjV4l-3fTAiDpW8EIG1ScqUNV2O1_jJhpnf2FTujFtJJn1n4GmPU7bAma6TRjZ5QDTg7JdKOo2TUDA6FPB2baUL6-gwYVde_C4',
    ),
    ImageModel(
      id: "v18",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=wnTx4N6o3tbYbzW1Ky31APJHvmaC--kRXYaJE57LLvU-mDE6X9rEZUQRKSEsEWEehj66Kpgimw3WfAvmJa6YdQz2Dfem48ZRv40ai0q8FNttXweJDPJsrOaqNBHxXTzm7d0QvgJa5T7_LDKCGun0xGbcBPIrpt85nOF1-NZmI1PVXSMc59-rpHYmlUdJh-Y8eeSp1GeN7WpgJBMDALEMYE3xWQUgzRIEJtWNmOydfOrynrOPH6-n63cibhs',
    ),
  ];

  static final imagesGTAvi = [
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=eFM4wn73juFiikKPLYmzTKGt8l2niUHvji5MxTsm8U51QWkjPqr0x70OEBZdniBAYFvbpJEQN-5rhkMB7S-lOm-g5tx4sGYhg7Z8-E8HrOMvO0jdm19NRk3OyBXYCbcKhRJS5gw4DOprtXKOVkfqDZt0WrwDO57fNvCbpA8W0joh5jY8pXYQ_4BM79u7FL5fPi46YXnNNCTUvsiqdBpCeZ0Er2qCoCpDJAmHYQ',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=VQUZobqOTmH4_RGtQe7HMzQ3UEltCfFpZyZ_FNrndlGLDuyTuS9CPf7s_zdHxVeM_YtlcWRfBWmLj6lanuPpekHiWk8JdiiYXStHm_L5yxJbAe4iXR1PZDjiFxTDQROg3A1sItKGE2wJUTGBW2lnetAYZkl3vAsNwmKnAo2QiMg5nMedVxIA6fXVQinxUemxEMUqqPTHCWgG1Uw7KIb9Z2QMEzbOj3sCmmqZiAR70kN4rKqY9yTWZmai-zs',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=y3_bQ0PJLVFYnQRDJvPV0dXvt7FvZgc0V7lKcx-ikgFw_R4ff81y_UeGwtUuwJncRS3nbp5Qb55IuBNonaQBY80VzfZmaJqeuyDhAD48_hfW-zMOWwkhNnMr_LRAiFutB5ycPDxQTuVBNh72fbYBtks0H_mypuqiooCpPQCTZGg2_YzOBOt-phB_OEGu--Y0xxJb2g8sYd9b57IBwkbq8t4ceeXCHikwJpQ-rw',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=9xyBlQZUVsUqWSx9R620pLSx-39OxCXaFyvFN2eeWtiUU3B69fgixG2AMEn12DocsWQfZhyb1xH1g9X1L7dK4gAbrL6DoQ11Sm7ytOdScLQpZQYxmKcAbalxdsMRQuYKvOgp2Az6HZkxpZqi16vuXijtllmlPkjQJ0p-GplN4IsUF4ury3WauA6q1df7Cil2kPrKYR5MCjnPYxKySDrI3QwRHpseDIJJF-pyaYh2-M39UXtHQrw79wpzBik',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=YME1JJnzC0-LGPf7S-ITJRiyMohmtnMo_PDEl0XRTaKA2wmRxs9qVcwW7SQrG_bnJuSsRuRlPB6NyItXYJcco56JseGNcOjxcQ0G8Ol4_lec3XfSngrTAPMv5dEfgJl19V_ODxdogFntS6QCWl8w2F7Xq-CCQrwdNF2qYQpfhdBVKCzGy9bUMcTY1rXFqWL3FilgPXAEXNNbu2vBPgc2e_iHJh2dL3SVlR_9nQ',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=iqYFpQmxN3CrcfHJwi66a1gQgK2JjEbRuyFbI78J97TKN_4OrRTj0JJhEODB4MkmM0OJfjmWhwwWDaEk67CuAoFqRBz0D6LOXjjBcuZ0c2s1m6OtC4BLVwem_gp8SO7q-h7PwoR93WSuEgQqxxMXyg7fPIxQyzvylg4LoY-cy8BqcZq-izRTb0tDbFFLSH71SFqjcGj7-Xa9fbcyJbZFwhcu8Nt-rlmwjkkmiA',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=8Bxki56s3lXTnhVDKHYOdWuUgxmsFA0qYPuL3D8FHS3h_d1GQgYWtj-Xiz21ixdNCVqlVzG7uNgC6iJyBVBWtHeh1E81xunj00C2gimUZNtIwae6HN0bJoNzv4xbu5kDMymeCYuXrv2eyNX0qdgRWTQRLu_cBdemmBj8R64aEjvn1QC1PFu-r2_ZsSJg8VRq0uzYxUIt24aPW3vi-iSU4P39QqYlmsFklGAMQgxQE1IUhUCbKnblDp9SyDs',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=yawKdaj8H7X_VYivCFWijhmFRNnltU7upm-6wRTYjrJlP3SlLVapGw9SRnlGwXTgTz_ssZs9xe8gdu4RgI9QunY3tWFzOhs9zXPR28xSPSQyi3OlaMnOPoP-6tkcFQ4YQ-9EdIjtQjXyBxJdmij2wDLQq9CB2rFpUny3YhwW16CXT7MrgaI5DEVD9qMx5bWy_4nxoThzJxgNYxxpLmGh2RK4lNFgPGnzXaRM5fg4Es3NcvNXGTdv8G-BRkY',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=O-fFwQJpO0vFUPl4yLufTmDey_FaG-GkDi-Ss05p_YAXyq65gReM_wQfYg1zXzdkc6vuGGMHAyHw5h6cQrPgh3m8E39tmQaToXxwGEtU5kRt7aru1uGnGeKfcTyFe7YfxeE998Dgk1z1tIdVh7NQa8cp_d0vzHmPpI7FCOuuI-UdPZLaOVKJWJyGgw2MUbicG078f-wWopKHdymRSRhsv1xthPKnhJubxlUubQ',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=6JSIMET2SWf-SsQWXtqLb86NxPHU8WGGgG0OZ4kONlINIJrzqnnKHpeM5L8mGz6liTaZcRG_F6dQ4vXbpUioPTLmGuwdXvxeZnDZXyHTJqmEuSkX7xhRKR-Pfjj5CWMOFNga2Ai9LKdRxNhXLlAIPNqO447oO2qwJ7veIJahTsZQGa011e0WFq0hDsb3gL388oMwizz9mBvrzhs02qNFVJHfDH7vscNcdULT6xCoZBW78x2QswA_nx9iVPU',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=A794rnMJhv7NCEmZouUFrZzKt1yAVeAXk-vS65RThGkmggMDrKcUboeqU1EVeY2CoVduD_NjZGcmxcenF-hfZ378lLw9J2RATVY2UBl2neHeKjBtajx_3_Ra1rUuK2J8dO1XOumzJl0tinooHfDeoNtG1Fgs5K4RDbrL3byKHI8IOXx-ruiynvW0iZ1haMt6rk9Kh814ZZjZel_6btEOrzx5NLfiv4ObkfukrpMubjvQaqsk4DDisAyBSsE',
    ),
    ImageModel(
      id: "iv2",
      imageUrl:
          'https://is.zobj.net/image-server/v1/images?r=UGntuA8vqMQucgWJWBtxCwzMA674bsNDpErq9850P3XvWFZcn50ALwvtMmFPYrxoOWU2PjMB2AIZLPVb_g_uvMI5yE4FzseEnCvKszNNg-KrwyXnJi0pciXq9CIrLoN2h6eMpWwPp9ONQ41netmWnXiTNSDaDP0R8xJGHgyiknYycfxd-5gwcpA5mfJc7OKFibyvc9dCcECunLTZJnIfBQ-NnlOfOyqiiwIUWC-XHmOEOOCJTulZUYsCpI0',
    ),
  ];

  static final _random = Random();
  static final images = [...imagesGTAv, ...imagesGTAvi]..shuffle(_random);

  static final categories = [
    CategoryModel(
      tag: 'V',
      name: 'Grand Theft Auto V',
      coverImageUrl:
          'https://is.zobj.net/image-server/v1/images?r=ZI8yWLIN6tqEOkGsB74v-0GRwD2VWSyq9l619261Sms5fvKa3C5iLdlPJBa7f2t6JJWCiyfJS6SDwIxLd-pGU0pefjC75Ea4Ji5t1qht-Az6EPws3siEasBx3hgZxo6N3HNcjwhIHIOiHFqNjax9oByqbTbM034xY7rOPAEeOc3ieDyMt6Do4LfrTTjp-ZqfbtA5XexmAg671tjV2NnIVSncxOkw-tv4qsKb2wsAiRr2ksQe89oic-xa3O8',
    ),
    CategoryModel(
      tag: 'VI',
      name: 'Grand Theft Auto VI',
      coverImageUrl:
          "https://is.zobj.net/image-server/v1/images?r=GPkkp8y-_SNG3ReAYQ5UPK08bZ-tsMnKpVa0y58txQOpjQTZ-9LKp-yckSxjNr2mU7eMrJXF-W1EjmzrftCgCKxUvQ3_b4wuQBbCHwCiSFT0kHU90nlxTehti33U03D5bhgVQ_wtQrep3cH7wF5YHY1JqBR_Iuqw-GxFlKR40u9jeP0iPUkbTiOcPvxxCxZj0r_tisVh5r-GFZoqdVnI4rS2bbjg4X1-wVZnQcSzogqc3A2q2Mfdn-SdtZM",
    ),
  ];
}
