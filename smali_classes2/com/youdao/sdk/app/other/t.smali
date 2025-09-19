.class public abstract Lcom/youdao/sdk/app/other/t;
.super Lcom/youdao/sdk/app/other/g;
.source "SourceFile"


# static fields
.field public static final MCC_CMCC:Ljava/lang/String; = "00"

.field public static final MCC_CTCC:Ljava/lang/String; = "03"

.field public static final MCC_CUCC:Ljava/lang/String; = "01"


# instance fields
.field protected appKey:Ljava/lang/String;

.field protected mContext:Landroid/content/Context;

.field protected mKeywords:Ljava/lang/String;

.field protected mLocation:Landroid/location/Location;

.field protected mTelephonyManager:Landroid/telephony/TelephonyManager;

.field protected mWifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 65
    invoke-direct {p0}, Lcom/youdao/sdk/app/other/g;-><init>()V

    .line 66
    iput-object p1, p0, Lcom/youdao/sdk/app/other/t;->mContext:Landroid/content/Context;

    .line 67
    iget-object v0, p0, Lcom/youdao/sdk/app/other/t;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    .line 68
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/youdao/sdk/app/other/t;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const-string v0, "wifi"

    .line 70
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lcom/youdao/sdk/app/other/t;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-void
.end method

.method private addParam(Ljava/lang/String;Lcom/youdao/sdk/app/other/h$a;)V
    .locals 0

    .line 160
    invoke-virtual {p2}, Lcom/youdao/sdk/app/other/h$a;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static getMacAddress()Ljava/lang/String;
    .locals 9

    const-string v0, "02:00:00:00:00:00"

    .line 194
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    :try_start_0
    const-string v2, "eth1"

    .line 197
    invoke-static {v2}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, "wlan0"

    .line 199
    invoke-static {v2}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v2

    :cond_0
    if-nez v2, :cond_1

    return-object v0

    .line 204
    :cond_1
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getHardwareAddress()[B

    move-result-object v2

    if-eqz v2, :cond_5

    .line 205
    array-length v3, v2

    if-nez v3, :cond_2

    goto :goto_1

    .line 208
    :cond_2
    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x1

    if-ge v5, v3, :cond_3

    aget-byte v7, v2, v5

    const-string v8, "%02X:"

    new-array v6, v6, [Ljava/lang/Object;

    .line 209
    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    aput-object v7, v6, v4

    invoke-static {v8, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 211
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 212
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    sub-int/2addr v2, v6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    .line 214
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_1
    return-object v0

    :catch_0
    move-exception v1

    const-string v2, "Exception encounted"

    .line 216
    invoke-static {v2, v1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private mncPortionLength(Ljava/lang/String;)I
    .locals 1

    .line 164
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x3

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method public abstract generateUrlMap()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method protected getNetworkOperator()Ljava/lang/String;
    .locals 3

    .line 223
    iget-object v0, p0, Lcom/youdao/sdk/app/other/t;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v0

    .line 224
    iget-object v1, p0, Lcom/youdao/sdk/app/other/t;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/youdao/sdk/app/other/t;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 225
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimState()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    .line 226
    iget-object v0, p0, Lcom/youdao/sdk/app/other/t;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method protected setAppKey(Ljava/lang/String;)V
    .locals 1

    const-string v0, "appKey"

    .line 91
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setCarrierName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "cn"

    .line 144
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setDensity(F)V
    .locals 2

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "sc_a"

    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setDetailNetworkType(I)V
    .locals 1

    .line 152
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "dct"

    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setImei(Ljava/lang/String;)V
    .locals 1

    const-string v0, "imei"

    .line 156
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setIsoCountryCode(Ljava/lang/String;)V
    .locals 1

    const-string v0, "iso"

    .line 140
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setKeywords(Ljava/lang/String;)V
    .locals 1

    const-string v0, "q"

    .line 99
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setLocation(Landroid/location/Location;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ll"

    .line 104
    invoke-virtual {p0, v1, v0}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "lla"

    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected setMccCode(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 129
    invoke-direct {p0, p1}, Lcom/youdao/sdk/app/other/t;->mncPortionLength(Ljava/lang/String;)I

    move-result v1

    .line 128
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v0, "mcc"

    .line 130
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setMncCode(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    .line 135
    :cond_0
    invoke-direct {p0, p1}, Lcom/youdao/sdk/app/other/t;->mncPortionLength(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v0, "mnc"

    .line 136
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setMraidFlag(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "mr"

    const-string v0, "1"

    .line 124
    invoke-virtual {p0, p1, v0}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected setNetworkType(Lcom/youdao/sdk/app/other/h$a;)V
    .locals 1

    const-string v0, "ct"

    .line 148
    invoke-direct {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Lcom/youdao/sdk/app/other/h$a;)V

    return-void
.end method

.method protected setOrientation(Ljava/lang/String;)V
    .locals 1

    const-string v0, "o"

    .line 115
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPackage(Ljava/lang/String;)V
    .locals 1

    const-string v0, "pkn"

    .line 233
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setSdkVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "nv"

    .line 95
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setTimezone(Ljava/lang/String;)V
    .locals 1

    const-string v0, "z"

    .line 111
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setWifi()V
    .locals 5

    .line 169
    iget-object v0, p0, Lcom/youdao/sdk/app/other/t;->mWifiManager:Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 175
    :try_start_0
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v2, "Unable to fectch connection wifi info"

    .line 178
    invoke-static {v2, v0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    if-nez v1, :cond_1

    return-void

    .line 182
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 183
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v3

    .line 184
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "02:00:00:00:00:00"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 185
    :cond_2
    invoke-static {}, Lcom/youdao/sdk/app/other/t;->getMacAddress()Ljava/lang/String;

    move-result-object v3

    .line 187
    :cond_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {p0, v1, v0}, Lcom/youdao/sdk/app/other/t;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public withAppKey(Ljava/lang/String;)Lcom/youdao/sdk/app/other/t;
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/youdao/sdk/app/other/t;->appKey:Ljava/lang/String;

    return-object p0
.end method

.method public withFacebookSupported(Z)Lcom/youdao/sdk/app/other/t;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-object p0
.end method

.method public withKeywords(Ljava/lang/String;)Lcom/youdao/sdk/app/other/t;
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/youdao/sdk/app/other/t;->mKeywords:Ljava/lang/String;

    return-object p0
.end method

.method public withLocation(Landroid/location/Location;)Lcom/youdao/sdk/app/other/t;
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/youdao/sdk/app/other/t;->mLocation:Landroid/location/Location;

    return-object p0
.end method
