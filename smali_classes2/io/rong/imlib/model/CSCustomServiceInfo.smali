.class public Lio/rong/imlib/model/CSCustomServiceInfo;
.super Ljava/lang/Object;
.source "CSCustomServiceInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/model/CSCustomServiceInfo$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/imlib/model/CSCustomServiceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "CSCustomServiceInfo"


# instance fields
.field private QQ:Ljava/lang/String;

.field private address:Ljava/lang/String;

.field private age:Ljava/lang/String;

.field private birthday:Ljava/lang/String;

.field private city:Ljava/lang/String;

.field private define:Ljava/lang/String;

.field private email:Ljava/lang/String;

.field private enterUrl:Ljava/lang/String;

.field private gender:Ljava/lang/String;

.field private grade:Ljava/lang/String;

.field public listUrl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private loginName:Ljava/lang/String;

.field private memo:Ljava/lang/String;

.field private mobileNo:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private nickName:Ljava/lang/String;

.field private page:Ljava/lang/String;

.field private portraitUrl:Ljava/lang/String;

.field private productId:Ljava/lang/String;

.field private profession:Ljava/lang/String;

.field private province:Ljava/lang/String;

.field private referrer:Ljava/lang/String;

.field private skillId:Ljava/lang/String;

.field private userId:Ljava/lang/String;

.field private weibo:Ljava/lang/String;

.field private weixin:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 738
    new-instance v0, Lio/rong/imlib/model/CSCustomServiceInfo$1;

    invoke-direct {v0}, Lio/rong/imlib/model/CSCustomServiceInfo$1;-><init>()V

    sput-object v0, Lio/rong/imlib/model/CSCustomServiceInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 19
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->userId:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->nickName:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->loginName:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->name:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->grade:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->gender:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->birthday:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->age:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->profession:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->portraitUrl:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->province:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->city:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->memo:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->mobileNo:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->email:Ljava/lang/String;

    .line 35
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->address:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->QQ:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weibo:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weixin:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->page:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->referrer:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->enterUrl:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->skillId:Ljava/lang/String;

    .line 44
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->listUrl:Ljava/util/List;

    .line 45
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->define:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->productId:Ljava/lang/String;

    .line 49
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 50
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->nickName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "CSCustomServiceInfo"

    const-string v1, "JSONException CSCustomServiceInfo: RongIMClient.getInstance() is null"

    .line 52
    invoke-static {v0, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 19
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->userId:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->nickName:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->loginName:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->name:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->grade:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->gender:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->birthday:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->age:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->profession:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->portraitUrl:Ljava/lang/String;

    .line 29
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->province:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->city:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->memo:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->mobileNo:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->email:Ljava/lang/String;

    .line 35
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->address:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->QQ:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weibo:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weixin:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->page:Ljava/lang/String;

    .line 41
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->referrer:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->enterUrl:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->skillId:Ljava/lang/String;

    .line 44
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->listUrl:Ljava/util/List;

    .line 45
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->define:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->productId:Ljava/lang/String;

    .line 426
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->userId:Ljava/lang/String;

    .line 427
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->nickName:Ljava/lang/String;

    .line 428
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->loginName:Ljava/lang/String;

    .line 429
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->name:Ljava/lang/String;

    .line 430
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->grade:Ljava/lang/String;

    .line 431
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->gender:Ljava/lang/String;

    .line 432
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->birthday:Ljava/lang/String;

    .line 433
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->age:Ljava/lang/String;

    .line 434
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->profession:Ljava/lang/String;

    .line 435
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->portraitUrl:Ljava/lang/String;

    .line 436
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->province:Ljava/lang/String;

    .line 437
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->city:Ljava/lang/String;

    .line 438
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->memo:Ljava/lang/String;

    .line 440
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->mobileNo:Ljava/lang/String;

    .line 441
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->email:Ljava/lang/String;

    .line 442
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->address:Ljava/lang/String;

    .line 443
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->QQ:Ljava/lang/String;

    .line 444
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weibo:Ljava/lang/String;

    .line 445
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weixin:Ljava/lang/String;

    .line 447
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->page:Ljava/lang/String;

    .line 448
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->referrer:Ljava/lang/String;

    .line 449
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->enterUrl:Ljava/lang/String;

    .line 450
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->skillId:Ljava/lang/String;

    .line 451
    const-class v0, Ljava/lang/String;

    invoke-static {p1, v0}, Lio/rong/common/ParcelUtils;->readListFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->listUrl:Ljava/util/List;

    .line 452
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->define:Ljava/lang/String;

    .line 453
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->productId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$002(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->userId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1002(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->province:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->nickName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1102(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->city:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1202(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->memo:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1302(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->mobileNo:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1402(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->email:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1502(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->address:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1602(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->QQ:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1702(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weibo:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1802(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weixin:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1902(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->page:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2002(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->referrer:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->loginName:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2102(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->enterUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2202(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->skillId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2302(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->define:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2402(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->productId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->name:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->grade:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->gender:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$602(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->birthday:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$702(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->age:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$802(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->profession:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$902(Lio/rong/imlib/model/CSCustomServiceInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 15
    iput-object p1, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->portraitUrl:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 597
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getAge()Ljava/lang/String;
    .locals 1

    .line 525
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->age:Ljava/lang/String;

    return-object v0
.end method

.method public getBirthday()Ljava/lang/String;
    .locals 1

    .line 516
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->birthday:Ljava/lang/String;

    return-object v0
.end method

.method public getCity()Ljava/lang/String;
    .locals 1

    .line 561
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->city:Ljava/lang/String;

    return-object v0
.end method

.method public getDefine()Ljava/lang/String;
    .locals 1

    .line 669
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->define:Ljava/lang/String;

    return-object v0
.end method

.method public getEmail()Ljava/lang/String;
    .locals 1

    .line 588
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->email:Ljava/lang/String;

    return-object v0
.end method

.method public getEnterUrl()Ljava/lang/String;
    .locals 1

    .line 651
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->enterUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getGender()Ljava/lang/String;
    .locals 1

    .line 507
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->gender:Ljava/lang/String;

    return-object v0
.end method

.method public getGrade()Ljava/lang/String;
    .locals 1

    .line 498
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->grade:Ljava/lang/String;

    return-object v0
.end method

.method public getListUrl()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 678
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->listUrl:Ljava/util/List;

    return-object v0
.end method

.method public getLoginName()Ljava/lang/String;
    .locals 1

    .line 480
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->loginName:Ljava/lang/String;

    return-object v0
.end method

.method public getMemo()Ljava/lang/String;
    .locals 1

    .line 570
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->memo:Ljava/lang/String;

    return-object v0
.end method

.method public getMobileNo()Ljava/lang/String;
    .locals 1

    .line 579
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->mobileNo:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 489
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNickName()Ljava/lang/String;
    .locals 1

    .line 471
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->nickName:Ljava/lang/String;

    return-object v0
.end method

.method public getPage()Ljava/lang/String;
    .locals 1

    .line 633
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->page:Ljava/lang/String;

    return-object v0
.end method

.method public getPortraitUrl()Ljava/lang/String;
    .locals 1

    .line 543
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->portraitUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getProductId()Ljava/lang/String;
    .locals 1

    .line 685
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->productId:Ljava/lang/String;

    return-object v0
.end method

.method public getProfession()Ljava/lang/String;
    .locals 1

    .line 534
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->profession:Ljava/lang/String;

    return-object v0
.end method

.method public getProvince()Ljava/lang/String;
    .locals 1

    .line 552
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->province:Ljava/lang/String;

    return-object v0
.end method

.method public getQQ()Ljava/lang/String;
    .locals 1

    .line 606
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->QQ:Ljava/lang/String;

    return-object v0
.end method

.method public getReferrer()Ljava/lang/String;
    .locals 1

    .line 642
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->referrer:Ljava/lang/String;

    return-object v0
.end method

.method public getSkillId()Ljava/lang/String;
    .locals 1

    .line 660
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->skillId:Ljava/lang/String;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    .line 462
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public getWeibo()Ljava/lang/String;
    .locals 1

    .line 615
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weibo:Ljava/lang/String;

    return-object v0
.end method

.method public getWeixin()Ljava/lang/String;
    .locals 1

    .line 624
    iget-object v0, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weixin:Ljava/lang/String;

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 706
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->userId:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 707
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->nickName:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 708
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->loginName:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 709
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->name:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 710
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->grade:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 712
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->gender:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 713
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->birthday:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 714
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->age:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 715
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->profession:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 716
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->portraitUrl:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 718
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->province:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 719
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->city:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 720
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->memo:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 722
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->mobileNo:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 723
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->email:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 724
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->address:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 725
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->QQ:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 726
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weibo:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 727
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->weixin:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 729
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->page:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 730
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->referrer:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 731
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->enterUrl:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 732
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->skillId:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 733
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->listUrl:Ljava/util/List;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/util/List;)V

    .line 734
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->define:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 735
    iget-object p2, p0, Lio/rong/imlib/model/CSCustomServiceInfo;->productId:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
