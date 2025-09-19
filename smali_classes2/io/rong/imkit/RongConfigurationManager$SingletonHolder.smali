.class Lio/rong/imkit/RongConfigurationManager$SingletonHolder;
.super Ljava/lang/Object;
.source "RongConfigurationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/RongConfigurationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SingletonHolder"
.end annotation


# static fields
.field static sInstance:Lio/rong/imkit/RongConfigurationManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Lio/rong/imkit/RongConfigurationManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/rong/imkit/RongConfigurationManager;-><init>(Lio/rong/imkit/RongConfigurationManager$1;)V

    sput-object v0, Lio/rong/imkit/RongConfigurationManager$SingletonHolder;->sInstance:Lio/rong/imkit/RongConfigurationManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
