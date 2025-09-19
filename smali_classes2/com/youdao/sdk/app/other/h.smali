.class public Lcom/youdao/sdk/app/other/h;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/app/other/h$a;
    }
.end annotation


# static fields
.field private static volatile a:Lcom/youdao/sdk/app/other/h;


# instance fields
.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private final h:Ljava/lang/String;

.field private final i:Ljava/lang/String;

.field private final j:Ljava/lang/String;

.field private final k:Ljava/lang/String;

.field private final l:Ljava/lang/String;

.field private final m:Ljava/lang/String;

.field private final n:Ljava/lang/String;

.field private final o:Ljava/lang/String;

.field private final p:Landroid/content/Context;

.field private final q:Landroid/net/ConnectivityManager;

.field private final r:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    .line 142
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    const-string v1, "connectivity"

    .line 143
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->q:Landroid/net/ConnectivityManager;

    .line 144
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->h:Ljava/lang/String;

    .line 145
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->i:Ljava/lang/String;

    .line 146
    sget-object v0, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->j:Ljava/lang/String;

    .line 147
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->o:Ljava/lang/String;

    .line 148
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->n:Ljava/lang/String;

    const-string v0, "1.7.3"

    .line 149
    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->k:Ljava/lang/String;

    const-string v0, "v1"

    .line 150
    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->l:Ljava/lang/String;

    .line 152
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/youdao/sdk/app/other/h;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->m:Ljava/lang/String;

    .line 153
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/youdao/sdk/app/other/h;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->r:Ljava/lang/String;

    .line 155
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    const-string v1, "phone"

    .line 156
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 158
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/youdao/sdk/app/other/h;->b:Ljava/lang/String;

    .line 159
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 160
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimState()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    .line 161
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/youdao/sdk/app/other/h;->b:Ljava/lang/String;

    .line 164
    :cond_0
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/youdao/sdk/app/other/h;->c:Ljava/lang/String;

    .line 167
    :try_start_0
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->d:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 169
    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->d:Ljava/lang/String;

    .line 172
    :goto_0
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/youdao/sdk/app/other/h;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/app/other/h;->e:Ljava/lang/String;

    .line 174
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "android_id"

    invoke-static {p1, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/youdao/sdk/app/other/h;->f:Ljava/lang/String;

    .line 176
    iget-object p1, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    invoke-static {p1}, Lcom/youdao/sdk/app/other/h;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/youdao/sdk/app/other/h;->g:Ljava/lang/String;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/youdao/sdk/app/other/h;
    .locals 2

    .line 64
    sget-object v0, Lcom/youdao/sdk/app/other/h;->a:Lcom/youdao/sdk/app/other/h;

    if-nez v0, :cond_1

    .line 66
    const-class v1, Lcom/youdao/sdk/app/other/h;

    monitor-enter v1

    .line 67
    :try_start_0
    sget-object v0, Lcom/youdao/sdk/app/other/h;->a:Lcom/youdao/sdk/app/other/h;

    if-nez v0, :cond_0

    .line 69
    new-instance v0, Lcom/youdao/sdk/app/other/h;

    invoke-direct {v0, p0}, Lcom/youdao/sdk/app/other/h;-><init>(Landroid/content/Context;)V

    .line 70
    sput-object v0, Lcom/youdao/sdk/app/other/h;->a:Lcom/youdao/sdk/app/other/h;

    .line 72
    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private static b(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 180
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static c(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 186
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, "Failed to retrieve PackageInfo#versionName."

    .line 189
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static d(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 196
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 197
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v1, 0x0

    .line 198
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 199
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, "Failed to retrieve PackageInfo#versionName."

    .line 201
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static e(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 215
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "android_id"

    .line 214
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    .line 216
    :cond_0
    invoke-static {p0}, Lcom/youdao/sdk/app/other/z;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 217
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sha:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "p"

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const-string v0, "l"

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    const-string v0, "s"

    goto :goto_0

    :cond_2
    const-string v0, "u"

    :goto_0
    return-object v0
.end method

.method public b()Lcom/youdao/sdk/app/other/h$a;
    .locals 2

    .line 239
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_NETWORK_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 240
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->q:Landroid/net/ConnectivityManager;

    .line 241
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 243
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    move v1, v0

    .line 245
    :cond_0
    invoke-static {v1}, Lcom/youdao/sdk/app/other/h$a;->access$000(I)Lcom/youdao/sdk/app/other/h$a;

    move-result-object v0

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 2

    .line 250
    :try_start_0
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    const-string v1, "phone"

    .line 251
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_0

    .line 253
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public d()I
    .locals 4

    .line 262
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_NETWORK_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_1

    .line 263
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->q:Landroid/net/ConnectivityManager;

    .line 264
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 266
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    .line 268
    :goto_0
    invoke-static {v2}, Lcom/youdao/sdk/app/other/h$a;->access$000(I)Lcom/youdao/sdk/app/other/h$a;

    move-result-object v2

    .line 269
    sget-object v3, Lcom/youdao/sdk/app/other/h$a;->MOBILE:Lcom/youdao/sdk/app/other/h$a;

    if-ne v2, v3, :cond_1

    .line 270
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v1

    :cond_1
    return v1
.end method

.method public e()F
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->p:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    return v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->b:Ljava/lang/String;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    .line 295
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->c:Ljava/lang/String;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->d:Ljava/lang/String;

    return-object v0
.end method

.method public i()Ljava/lang/String;
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->e:Ljava/lang/String;

    return-object v0
.end method

.method public j()Ljava/lang/String;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->f:Ljava/lang/String;

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->g:Ljava/lang/String;

    return-object v0
.end method

.method public l()Ljava/lang/String;
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->h:Ljava/lang/String;

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .locals 1

    .line 332
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->i:Ljava/lang/String;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .locals 1

    .line 339
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->j:Ljava/lang/String;

    return-object v0
.end method

.method public o()Ljava/lang/String;
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->k:Ljava/lang/String;

    return-object v0
.end method

.method public p()Ljava/lang/String;
    .locals 1

    .line 353
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->l:Ljava/lang/String;

    return-object v0
.end method

.method public q()Ljava/lang/String;
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->m:Ljava/lang/String;

    return-object v0
.end method

.method public r()Ljava/lang/String;
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/youdao/sdk/app/other/h;->r:Ljava/lang/String;

    return-object v0
.end method
