.class public Lcom/mob/tools/utils/d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/tools/utils/d$a;
    }
.end annotation


# static fields
.field private static a:Lcom/mob/tools/utils/d;


# instance fields
.field private b:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/mob/tools/utils/d;
    .locals 2

    .line 42
    sget-object v0, Lcom/mob/tools/utils/d;->a:Lcom/mob/tools/utils/d;

    if-nez v0, :cond_1

    .line 43
    const-class v0, Lcom/mob/tools/utils/d;

    monitor-enter v0

    .line 44
    :try_start_0
    sget-object v1, Lcom/mob/tools/utils/d;->a:Lcom/mob/tools/utils/d;

    if-nez v1, :cond_0

    .line 45
    new-instance v1, Lcom/mob/tools/utils/d;

    invoke-direct {v1}, Lcom/mob/tools/utils/d;-><init>()V

    sput-object v1, Lcom/mob/tools/utils/d;->a:Lcom/mob/tools/utils/d;

    .line 47
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 49
    :cond_1
    :goto_0
    sget-object v0, Lcom/mob/tools/utils/d;->a:Lcom/mob/tools/utils/d;

    return-object v0
.end method

.method private a(Lcom/mob/tools/utils/d$a;)Ljava/lang/String;
    .locals 1

    .line 139
    sget-object v0, Lcom/mob/tools/utils/d$1;->a:[I

    invoke-virtual {p1}, Lcom/mob/tools/utils/d$a;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    const-string p1, "019\'djedfdfedgdi1g\'dcfddcdifh:jgdEdkfddidc"

    .line 209
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :pswitch_0
    const-string p1, "021Ifhdkfhfd:gYee%f8fdSg?eedfdcdfdhddGfGdjfhdied8e"

    .line 205
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :pswitch_1
    const-string p1, "023Ydjedfdfedgdi^gYdcfdLeFdgfediVdMfddjeddffd-cKeddcOf"

    .line 198
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 199
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "015(djedfdfedgdiNgLdcfddjeddffddidc"

    .line 200
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :pswitch_2
    const-string p1, "018!djedfdfedgdi!g:dcfddgdidd]fYdjfhdied$e"

    .line 194
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :pswitch_3
    const-string p1, "0206djedfd^cid7fddkdg;e8edfhfdddRfQdjfhdiedTe"

    .line 190
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :pswitch_4
    const-string p1, "014<djedfddjeddffddd5fTdjfhdiedUe"

    .line 186
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :pswitch_5
    const-string p1, "020UdjedfdfhdfTdIdjPi:difh\'de9fddd;f*djfhdiedBe"

    .line 182
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_0

    :pswitch_6
    const-string p1, "024:djedfdfedgdi[g?dcfdddYfUdjfhdied!eRfddjPfgfd4fh;f"

    .line 178
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_7
    const-string p1, "022Idjedfdfedgdi7gBdcfdfh<feNfhMfPfddd8f,djfhdied e"

    .line 174
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_8
    const-string p1, "0230djedfd2gfiJddfddjXfgfd_fh)f;fdddZfTdjfhdiedXe"

    .line 170
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_9
    const-string p1, "027WdjedfddddiddedfdedfhfdfedgdiXgEdcfddcdifhAjgdOdkfddidc"

    .line 163
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 164
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "0188djedfddddiddedfdedfhfddd0f>djfhdiedOe"

    .line 165
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_a
    const-string p1, "024Fdjedfdfedgdi-gMdcfddd f=djfhdiedAeTfded[jj=eddjeddf"

    .line 159
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_b
    const-string p1, "028LdjedfdfedgdiMg+dcfddd1f4djfhdied:eGfddiEec6dj$f3df@feidg"

    .line 155
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_c
    const-string p1, "019Ldjedfdfedgdi@g1dcfddcdifh)jgdGdkfddidc"

    .line 150
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_d
    const-string p1, "021!djedfdfedgdi$g!dcfdddUfCdjfhdied+eMfd^fMdfdgdi"

    .line 145
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :pswitch_e
    const-string p1, "0235djedfddfdidgdifddgdifddd!f.djfhdied@eJfdJed[df0f"

    .line 141
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 212
    :cond_0
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "019)djedfdfedgdi]gFdcfddcdifhXjgd-dkfddidc"

    .line 213
    invoke-static {p1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    :try_start_0
    const-string v0, "027deZdcdjeddidcfdedfhfdejdkfh2ifBdfgidjed2jf.djHiPdi6fNfh"

    .line 232
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/ReflectHelper;->importClass(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0033ee\'fi"

    .line 233
    invoke-static {v1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Lcom/mob/tools/utils/ReflectHelper;->invokeStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 235
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 238
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method private c()Lcom/mob/tools/utils/d$a;
    .locals 6

    const-string v0, "ro.miui.ui.version.code"

    .line 78
    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "023SdjedfddfdidgdifddgdifdddNf^djfhdiedXe_fdTed8dfXf"

    .line 79
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "ro.miui.internal.storage"

    .line 80
    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    const-string v0, "021Ddjedfdfedgdi5gWdcfdddYfPdjfhdiedUeLfd%fWdfdgdi"

    .line 82
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "ro.build.hw_emui_api_level"

    .line 83
    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "ro.confg.hw_systemversion"

    .line 84
    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_5

    :cond_1
    const-string v0, "026jf%djfhdifh,iTfdfhdkfhfddgfh\'f]fdef<gDdkdfLf]fddiVc@ed!e"

    .line 86
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "026;djedfddf<f2digddgfdfhUfi5dg>j\'ffdigd_d0djdcfdefGg3dkdf^f"

    .line 87
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "018-djedfdefGg9dkdfVf)fdQjWdgfe@g@difhChfFdc"

    .line 88
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_4

    :cond_2
    const-string v0, "024cNeddffdfhEd^dffhdg[e6eefdfh6jfJeefddcdifh5dSfe*gf"

    .line 90
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "init.svc.health-hal-2-1-samsung"

    .line 91
    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_3

    :cond_3
    const-string v0, "024?djedfdfedgdi6g6dcfddd%fDdjfhdied\'eEfded^jj:eddjeddf"

    .line 93
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 94
    sget-object v0, Lcom/mob/tools/utils/d$a;->e:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_4
    const-string v0, "027$djedfddddiddedfdedfhfdfedgdiWgVdcfddcdifhAjgd.dkfddidc"

    .line 95
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "018TdjedfddddiddedfdedfhfdddHfKdjfhdiedUe"

    .line 96
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_2

    :cond_5
    const-string v0, "023_djedfdTgfi6ddfddjPfgfdDfh<fWfddd_f5djfhdied^e"

    .line 98
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 99
    sget-object v0, Lcom/mob/tools/utils/d$a;->g:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_6
    const-string v0, "0222djedfdfedgdiJgKdcfdfh@fe fhEf-fddd%f5djfhdied3e"

    .line 100
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 101
    sget-object v0, Lcom/mob/tools/utils/d$a;->h:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_7
    const-string v0, "014deQdcdjeddidchieeededee_gf"

    .line 102
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0261djedfd@cXeddffdeeededeeDgfMfd1cgGdiZfei;didcfe?dHfhLf"

    invoke-static {v1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 103
    sget-object v0, Lcom/mob/tools/utils/d$a;->i:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_8
    const-string v0, "020Vdjedfdfhdf?d dj5iWdifh-de-fddd(f-djfhdiedNe"

    .line 104
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 105
    sget-object v0, Lcom/mob/tools/utils/d$a;->k:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_9
    const-string v0, "014Odjedfddjeddffddd:f>djfhdiedRe"

    .line 106
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 107
    sget-object v0, Lcom/mob/tools/utils/d$a;->l:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_a
    const-string v0, "020\'djedfd*cid3fddkdg,e]edfhfddd;fWdjfhdiedVe"

    .line 108
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 109
    sget-object v0, Lcom/mob/tools/utils/d$a;->m:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_b
    const-string v0, "018Qdjedfdfedgdi_g[dcfddgdidd:fLdjfhdied@e"

    .line 110
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 111
    sget-object v0, Lcom/mob/tools/utils/d$a;->n:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_c
    const-string v0, "023 djedfdfedgdiCg:dcfdWe)dgfedi>d>fddjeddffd*c6eddc0f"

    .line 112
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "015$djedfdfedgdiLg?dcfddjeddffddidc"

    .line 113
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_1

    :cond_d
    const-string v0, "021*fhdkfhfd.gVeeSf)fd3g\'eedfdcdfdhddJfXdjfhdiedFe"

    .line 115
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 116
    sget-object v0, Lcom/mob/tools/utils/d$a;->p:Lcom/mob/tools/utils/d$a;

    return-object v0

    :cond_e
    const-string v0, "019Odjedfdfedgdi_g$dcfddcdifh*jgd@dkfddidc"

    .line 117
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "019Edjedfdfedgdi%g1dcfddcdifh6jgd>dkfddidc"

    .line 118
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "amigo([\\d.]+)[a-zA-Z]*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 119
    sget-object v0, Lcom/mob/tools/utils/d$a;->q:Lcom/mob/tools/utils/d$a;

    return-object v0

    .line 122
    :cond_f
    invoke-static {}, Lcom/mob/tools/utils/d$a;->values()[Lcom/mob/tools/utils/d$a;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_11

    aget-object v3, v0, v2

    .line 123
    invoke-virtual {v3}, Lcom/mob/tools/utils/d$a;->a()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0}, Lcom/mob/tools/utils/d;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10

    return-object v3

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 128
    :cond_11
    sget-object v0, Lcom/mob/tools/utils/d$a;->r:Lcom/mob/tools/utils/d$a;

    return-object v0

    .line 114
    :cond_12
    :goto_1
    sget-object v0, Lcom/mob/tools/utils/d$a;->o:Lcom/mob/tools/utils/d$a;

    return-object v0

    .line 97
    :cond_13
    :goto_2
    sget-object v0, Lcom/mob/tools/utils/d$a;->f:Lcom/mob/tools/utils/d$a;

    return-object v0

    .line 92
    :cond_14
    :goto_3
    sget-object v0, Lcom/mob/tools/utils/d$a;->d:Lcom/mob/tools/utils/d$a;

    return-object v0

    .line 89
    :cond_15
    :goto_4
    sget-object v0, Lcom/mob/tools/utils/d$a;->c:Lcom/mob/tools/utils/d$a;

    return-object v0

    .line 85
    :cond_16
    :goto_5
    sget-object v0, Lcom/mob/tools/utils/d$a;->b:Lcom/mob/tools/utils/d$a;

    return-object v0

    .line 81
    :cond_17
    :goto_6
    sget-object v0, Lcom/mob/tools/utils/d$a;->a:Lcom/mob/tools/utils/d$a;

    return-object v0
.end method

.method private d()Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/mob/tools/utils/d;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 225
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    iput-object v0, p0, Lcom/mob/tools/utils/d;->b:Ljava/lang/String;

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/mob/tools/utils/d;->b:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public b()Ljava/lang/String;
    .locals 2

    .line 60
    :try_start_0
    invoke-direct {p0}, Lcom/mob/tools/utils/d;->c()Lcom/mob/tools/utils/d$a;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/d;->a(Lcom/mob/tools/utils/d$a;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 62
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->e(Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
