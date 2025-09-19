.class Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;
.super Ljava/lang/Object;
.source "CustomServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/cs/CustomServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CustomServiceProfile"
.end annotation


# instance fields
.field customServiceListener:Lio/rong/imlib/ICustomServiceListener;

.field groupList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/CSGroupItem;",
            ">;"
        }
    .end annotation
.end field

.field mode:Lio/rong/imlib/model/CustomServiceMode;

.field name:Ljava/lang/String;

.field pid:Ljava/lang/String;

.field portrait:Ljava/lang/String;

.field showResolveStatus:Z

.field sid:Ljava/lang/String;

.field time:J

.field uid:Ljava/lang/String;

.field welcome:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imlib/cs/CustomServiceManager$1;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;-><init>()V

    return-void
.end method
