.class Lio/rong/imkit/RongMessageItemLongClickActionManager$Holder;
.super Ljava/lang/Object;
.source "RongMessageItemLongClickActionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/RongMessageItemLongClickActionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field static instance:Lio/rong/imkit/RongMessageItemLongClickActionManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Lio/rong/imkit/RongMessageItemLongClickActionManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/rong/imkit/RongMessageItemLongClickActionManager;-><init>(Lio/rong/imkit/RongMessageItemLongClickActionManager$1;)V

    sput-object v0, Lio/rong/imkit/RongMessageItemLongClickActionManager$Holder;->instance:Lio/rong/imkit/RongMessageItemLongClickActionManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
