.class public Lcom/yanhua/femv2/device/business/FunctionUrl;
.super Ljava/lang/Object;
.source "FunctionUrl.java"


# static fields
.field public static final CAR_CODE:Ljava/lang/String; = "CARCODE"

.field public static final CarType:Ljava/lang/String; = "CarType"

.field public static final FunctionID:Ljava/lang/String; = "FunctionID"

.field private static final ID:Ljava/lang/String; = "ID"

.field public static final INDEX:Ljava/lang/String; = "INDEX"

.field public static final OFFLINE:Ljava/lang/String; = "offline"

.field public static final PROCEDURE:Ljava/lang/String; = "PROCEDURE"

.field public static final RunMode:Ljava/lang/String; = "RunMode"


# instance fields
.field private mMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mWebUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mWebUrl:Ljava/lang/String;

    .line 28
    invoke-static {p1}, Lcom/yanhua/femv2/utils/UrlParser;->parse(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mMap:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public carCode()Ljava/lang/String;
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mMap:Ljava/util/HashMap;

    const-string v1, "CARCODE"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public carType()Ljava/lang/String;
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mMap:Ljava/util/HashMap;

    const-string v1, "CarType"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public functionID()Ljava/lang/String;
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mMap:Ljava/util/HashMap;

    const-string v1, "FunctionID"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getRunMode()Ljava/lang/String;
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mMap:Ljava/util/HashMap;

    const-string v1, "RunMode"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getWebUrl()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mWebUrl:Ljava/lang/String;

    return-object v0
.end method

.method public id()Ljava/lang/String;
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mMap:Ljava/util/HashMap;

    const-string v1, "ID"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public index()Ljava/lang/String;
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mMap:Ljava/util/HashMap;

    const-string v1, "INDEX"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public isOnline()Z
    .locals 2

    .line 81
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FunctionUrl;->getRunMode()Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 83
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FunctionUrl;->getRunMode()Ljava/lang/String;

    move-result-object v0

    const-string v1, "offline"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public procedure()Ljava/lang/String;
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FunctionUrl;->mMap:Ljava/util/HashMap;

    const-string v1, "PROCEDURE"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
