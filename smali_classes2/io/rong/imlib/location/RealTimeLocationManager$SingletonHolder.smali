.class Lio/rong/imlib/location/RealTimeLocationManager$SingletonHolder;
.super Ljava/lang/Object;
.source "RealTimeLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/location/RealTimeLocationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SingletonHolder"
.end annotation


# static fields
.field static sIns:Lio/rong/imlib/location/RealTimeLocationManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 154
    new-instance v0, Lio/rong/imlib/location/RealTimeLocationManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/rong/imlib/location/RealTimeLocationManager;-><init>(Lio/rong/imlib/location/RealTimeLocationManager$1;)V

    sput-object v0, Lio/rong/imlib/location/RealTimeLocationManager$SingletonHolder;->sIns:Lio/rong/imlib/location/RealTimeLocationManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
