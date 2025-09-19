.class public Lcom/mob/tools/a/i;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/content/Context;Ljava/lang/String;)Landroid/location/Location;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 30
    invoke-static/range {p1 .. p1}, Lcom/mob/tools/a/i;->a(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 33
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-ge v2, v4, :cond_1

    return-object v3

    .line 36
    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v2

    .line 38
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1f

    const-string v12, "$"

    const/4 v13, 0x2

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-lt v4, v11, :cond_2

    .line 39
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "036fg.feflgffkfehf.i8gf>efkQfkgf5gQhfheOf,hj9kQhegfYefk:fkgf@gDih>hGfgfi.hZhj,k"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "007ThkfifkNi?feNhPfl"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 39
    invoke-virtual {v2, v4}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 41
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "036fg[feflgffkfehfVi8gf4efk?fkgf3g,hfhe=f$hj+kHhegfCefkDfkgf>g9ih1h+fgfi\'h+hj-k"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 42
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "007-hkfifk@i7feMh.fl"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v4, "005Ahgfifk)i3fe"

    .line 43
    invoke-static {v4}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, v2

    .line 41
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_0

    :cond_2
    const-string v4, "032fg9feflgffkfehfBiGgf[efk!fkgfUg1hfhegf1efkJfkgf,g%ih_hIfgfiVhRhjJk"

    .line 45
    invoke-static {v4}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const-string v4, "028e<flChfkhThnflgffhhmOhlKfl8hefkh?feikflgffffkfeMhDfl"

    .line 46
    invoke-static {v4}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v4, 0x4

    new-array v9, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v9, v15

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v9, v14

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v9, v13

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x3

    aput-object v5, v9, v10

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v15

    .line 48
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v14

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v13

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v10

    move-object v5, v2

    move-object v10, v4

    .line 45
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 50
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "033fg2feflgffkfehf2iNgfNefk>fkgfJg7hfgkhegf]efkVfkgf-gDil)fgf%ggSh3fl"

    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "004\'glKk>fihg"

    .line 51
    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "027Zgmihgngjglgnijgmgkiegjfjgg=hkRhe2f>hj]kGhegf!efk]fkgf)g"

    .line 52
    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 50
    invoke-virtual {v2, v5, v6, v3}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v5, "025fgPfeflgffkfehfgfhjhfglPh%flfffk^ehEil]fgfLgg3h,fl"

    .line 53
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const-string v5, "010Sgg$hk@glQhGflfffkJeh"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v14, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v9, v15

    new-array v10, v14, [Ljava/lang/Object;

    const-string v5, "008i4gf[efk)fkgf6g"

    .line 54
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v10, v15

    move-object v5, v2

    .line 53
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v12, v5

    check-cast v12, Landroid/os/IBinder;

    .line 55
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v10

    .line 56
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v9

    :try_start_0
    const-string v5, "033fgGfeflgffkfehf\'i+gf,efk[fkgf$g7hfgkhegfLefk:fkgf!g7il[fgfVggIh:fl"

    .line 58
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 59
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v11, :cond_3

    .line 60
    invoke-virtual {v10, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 61
    check-cast v4, Landroid/os/Parcelable;

    invoke-virtual {v10, v4, v15}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    move-object v2, v9

    move-object v4, v10

    goto :goto_1

    .line 64
    :cond_3
    invoke-virtual {v10, v14}, Landroid/os/Parcel;->writeInt(I)V

    .line 65
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v0, "0139hhflfk0khDgmgfik fUflOehi"

    invoke-static {v0}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v0, v13, [Ljava/lang/Class;

    const-class v5, Landroid/os/Parcel;

    aput-object v5, v0, v15

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v0, v14

    new-array v11, v13, [Ljava/lang/Object;

    aput-object v10, v11, v15

    .line 67
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v11, v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v5, v2

    move-object v7, v4

    move-object v2, v9

    move-object v9, v0

    move-object v4, v10

    move-object v10, v11

    .line 65
    :try_start_1
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 70
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1e

    if-lt v0, v5, :cond_4

    .line 71
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 73
    :cond_4
    invoke-interface {v12, v3, v4, v2, v15}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 74
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 75
    sget-object v0, Landroid/location/Location;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v2, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Location;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/mob/tools/a/h;->b(Landroid/content/Context;)Z

    .line 78
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 79
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v2, v9

    move-object v4, v10

    .line 77
    :goto_2
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/mob/tools/a/h;->b(Landroid/content/Context;)Z

    .line 78
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 79
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 80
    throw v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;J)Landroid/location/Location;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 84
    invoke-static/range {p1 .. p1}, Lcom/mob/tools/a/i;->a(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 87
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-ge v2, v4, :cond_1

    return-object v3

    .line 90
    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v2

    .line 91
    new-instance v4, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v4}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 93
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1f

    const/4 v12, 0x3

    const-string v13, "$"

    const/4 v14, 0x2

    const/4 v15, 0x1

    const/4 v10, 0x0

    if-lt v5, v11, :cond_2

    .line 94
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "032fg(feflgffkfehf0i]gfNefkWfkgf1g!hfhegfYefkQfkgf=g4ihIhHfgfi\'hOhjJk"

    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "007Shkfifk^i7fe-h;fl"

    .line 95
    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v15, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v10

    new-array v7, v15, [Ljava/lang/Object;

    const-wide/16 v8, 0x0

    .line 96
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    aput-object v8, v7, v10

    .line 94
    invoke-virtual {v2, v5, v6, v7}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 97
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "032fg$feflgffkfehfBiNgf9efkBfkgf]g]hfhegf(efk+fkgf(gEih!hJfgfi;h6hj^k"

    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "007-hkfifkPi\'fe h:fl"

    .line 98
    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v5, "0052hgfifk*iRfe"

    .line 99
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/16 v16, 0x0

    move-object v5, v2

    const/4 v3, 0x0

    move-object/from16 v10, v16

    .line 97
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    const-string v5, "032fgDfeflgffkfehfCi<gf=efkSfkgf.gNhfhegf0efkDfkgf\'g_ihSh^fgfiLhIhj?k"

    .line 101
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const-string v5, "028e1fl?hfkhZhnflgffhhm;hl,fl\'hefkhPfeikflgffffkfeHh_fl"

    .line 102
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v5, 0x4

    new-array v9, v5, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v3

    sget-object v10, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v15

    sget-object v10, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v14

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v12

    new-array v10, v5, [Ljava/lang/Object;

    aput-object v0, v10, v3

    .line 104
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v10, v15

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v10, v14

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v10, v12

    move-object v5, v2

    .line 101
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    :goto_0
    move-object/from16 v16, v5

    const-string v5, "025fgDfeflgffkfehfgfhjhfgl1h7flfffk_ehOil\'fgf>gg<hFfl"

    .line 106
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const-string v5, "010HggQhkJgl,hPflfffk,eh"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v15, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v9, v3

    new-array v10, v15, [Ljava/lang/Object;

    const-string v5, "008i5gfAefkIfkgf=g"

    .line 107
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v10, v3

    move-object v5, v2

    .line 106
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Landroid/os/IBinder;

    .line 108
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v9

    .line 109
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8

    :try_start_0
    const-string v5, "033fg%feflgffkfehfOi-gf2efk>fkgf_g2hfgkhegf$efk\'fkgf8gFilNfgfCggQhXfl"

    .line 112
    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 113
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v11, :cond_3

    .line 115
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 116
    move-object/from16 v0, v16

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {v9, v0, v3}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 117
    new-instance v0, Lcom/mob/tools/a/i$1;

    invoke-direct {v0, v4}, Lcom/mob/tools/a/i$1;-><init>(Ljava/util/concurrent/BlockingQueue;)V

    .line 127
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "032fgEfeflgffkfehfSiAgf>efkAfkgf2g7hfhegf7efk9fkgf<g=ilCfgf]gg]hHfl"

    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "027+jm@hkAijfiflflFhgk=hegf<efkPfkgfHgAgmflUfg?hj<l?gffl0k"

    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v12, [Ljava/lang/Class;

    const-class v7, Ljava/util/concurrent/Executor;

    aput-object v7, v6, v3

    const-class v7, Ljava/util/function/Consumer;

    aput-object v7, v6, v15

    const-class v7, Landroid/os/CancellationSignal;

    aput-object v7, v6, v14

    new-array v7, v12, [Ljava/lang/Object;

    .line 130
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v11

    aput-object v11, v7, v3

    aput-object v0, v7, v15

    const/4 v11, 0x0

    aput-object v11, v7, v14

    .line 127
    invoke-virtual {v2, v5, v6, v7}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 131
    const-class v6, Landroid/app/AppOpsManager;

    const/4 v7, 0x0

    const-string v5, "012kTgfihRheh2fkffIh=flgkfe"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-array v14, v15, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    aput-object v5, v14, v3

    new-array v15, v15, [Ljava/lang/Object;

    aput-object v0, v15, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    move-object v5, v2

    move-object v3, v8

    move-object v8, v12

    move-object v12, v9

    move-object v9, v14

    move-object v14, v10

    move-object v10, v15

    :try_start_1
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 133
    check-cast v11, Landroid/os/IInterface;

    invoke-virtual {v12, v11}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 134
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v12, v6}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 135
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v12, v6}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 136
    invoke-virtual {v12, v5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 138
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "033fg@feflgffkfehfYi%gfSefk\'fkgf4g,hfgkhegfDefk=fkgf9g<ilKfgf5ggCh(fl"

    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 139
    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "004Ogl)k)fihg"

    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "030)gmihgngjglgnijgmgkiegjfjgg>hk:ijfiflfl_hgk:hegfOefkUfkgf)g"

    .line 140
    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 138
    invoke-virtual {v2, v5, v6, v7}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v0, 0x0

    .line 141
    invoke-interface {v14, v2, v12, v3, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v5, v12

    goto/16 :goto_2

    :catchall_0
    move-exception v0

    move-object v5, v12

    goto/16 :goto_3

    :cond_3
    move-object v3, v8

    move-object v11, v10

    move-object v10, v9

    .line 144
    :try_start_2
    invoke-virtual {v10, v15}, Landroid/os/Parcel;->writeInt(I)V

    .line 145
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v5, "0137hhflfk>khDgmgfikAf$fl,ehi"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v14, [Ljava/lang/Class;

    const-class v5, Landroid/os/Parcel;

    const/4 v0, 0x0

    aput-object v5, v9, v0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v9, v15

    new-array v7, v14, [Ljava/lang/Object;

    aput-object v10, v7, v0

    .line 147
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v7, v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object v5, v2

    move-object/from16 v17, v7

    move-object/from16 v7, v16

    move-object/from16 v18, v10

    move-object/from16 v10, v17

    .line 145
    :try_start_3
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    new-instance v5, Lcom/mob/tools/a/i$2;

    invoke-direct {v5, v4}, Lcom/mob/tools/a/i$2;-><init>(Ljava/util/concurrent/BlockingQueue;)V

    .line 173
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1e

    if-lt v6, v7, :cond_4

    .line 175
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "032fg[feflgffkfehfOi6gfLefkNfkgfGg hfhegf$efk6fkgf5gZil*fgf)gg\'h<fl"

    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "0255hegf?efkQfkgf[g@hefkhjMkhgh_flgmflNfgNhj%l(gffl;k"

    .line 176
    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v14, [Ljava/lang/Class;

    const-class v8, Landroid/location/LocationManager;

    const/4 v0, 0x0

    aput-object v8, v7, v0

    const-class v8, Landroid/location/LocationListener;

    aput-object v8, v7, v15

    new-array v8, v14, [Ljava/lang/Object;

    const-string v9, "008iJgfIefk>fkgfWg"

    .line 178
    invoke-static {v9}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    const/4 v0, 0x0

    aput-object v9, v8, v0

    aput-object v5, v8, v15

    .line 175
    invoke-virtual {v2, v6, v7, v8}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 179
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v5, "008;fl-h:ggfkhj(kh3fl"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v15, [Ljava/lang/Class;

    const-class v5, Ljava/util/concurrent/Executor;

    const/4 v0, 0x0

    aput-object v5, v9, v0

    new-array v10, v15, [Ljava/lang/Object;

    .line 180
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v5

    aput-object v5, v10, v0

    move-object v5, v2

    move-object v7, v12

    .line 179
    invoke-virtual/range {v5 .. v10}, Lcom/mob/tools/a/h;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 183
    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "032fg^feflgffkfehf5i!gf,efkGfkgf7g7hfhegfNefk fkgfYg[il3fgfNgg3h,fl"

    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "0175hefkhjVkhghNflgmflMfgOhjXl*gffl[k"

    .line 184
    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v12, [Ljava/lang/Class;

    const-class v8, Landroid/location/LocationManager;

    const/4 v0, 0x0

    aput-object v8, v7, v0

    const-class v8, Landroid/location/LocationListener;

    aput-object v8, v7, v15

    const-class v8, Landroid/os/Looper;

    aput-object v8, v7, v14

    new-array v8, v12, [Ljava/lang/Object;

    const-string v9, "008i)gfKefk[fkgf]g"

    .line 186
    invoke-static {v9}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    const/4 v0, 0x0

    aput-object v9, v8, v0

    aput-object v5, v8, v15

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    aput-object v5, v8, v14

    .line 183
    invoke-virtual {v2, v6, v7, v8}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 188
    :goto_1
    check-cast v12, Landroid/os/IBinder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object/from16 v5, v18

    :try_start_4
    invoke-virtual {v5, v12}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    const/4 v0, 0x0

    .line 189
    invoke-virtual {v5, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 190
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 192
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "033fgBfeflgffkfehfIiUgf*efk*fkgfZgIhfgkhegf>efkAfkgf1gFil(fgf]gg@hHfl"

    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 193
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "004JglJkPfihg"

    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "034*gmihgngjglgnijgmgkiegjfjflMh*fgfiBhYhj*kQhegf5efk*fkgfTg=giAl$fe5fkhGhj"

    .line 194
    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    .line 192
    invoke-virtual {v2, v6, v7, v8}, Lcom/mob/tools/a/h;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v0, 0x0

    .line 195
    invoke-interface {v11, v2, v5, v3, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 197
    :goto_2
    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    .line 198
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide/from16 v6, p2

    invoke-interface {v4, v6, v7, v0}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Location;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 201
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 202
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 203
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mob/tools/a/h;->b(Landroid/content/Context;)Z

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object/from16 v5, v18

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object v5, v10

    goto :goto_3

    :catchall_4
    move-exception v0

    move-object v3, v8

    move-object v5, v9

    .line 201
    :goto_3
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 202
    invoke-virtual {v5}, Landroid/os/Parcel;->recycle()V

    .line 203
    invoke-static/range {p0 .. p0}, Lcom/mob/tools/a/h;->a(Landroid/content/Context;)Lcom/mob/tools/a/h;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mob/tools/a/h;->b(Landroid/content/Context;)Z

    .line 204
    throw v0
.end method

.method public static a(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "003Igg%l^hj"

    .line 209
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 210
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v1

    const-string v2, "039fg4feflgffkfehfHlh1flfhfkhjhjfkgfBgFhfgnijijigglglfjhngkgjigfjheieijgngmgkiegj"

    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mob/tools/a/a;->h(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_0
    const-string v1, "007ghkGhhgfflfn"

    .line 211
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 212
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v1

    const-string v2, "039fgEfeflgffkfehf%lh7flfhfkhjhjfkgfMg(hfgnijijigglglfjhngkgjigfjheieijgngmgkiegj"

    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mob/tools/a/a;->h(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    const-string v1, "007ghk hhgfflfn"

    .line 213
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 214
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p0

    const-string v1, "041fg7feflgffkfehfNlh>flfhfkhjhjfkgfMgNhfgnijijigglglfjijiegnihgligfjheieijgngmgkiegj"

    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lcom/mob/tools/a/a;->h(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0

    :catchall_0
    move-exception p0

    .line 216
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    return v0
.end method
