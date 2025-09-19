.class Lio/rong/imlib/location/RealTimeLocation$2;
.super Ljava/lang/Object;
.source "RealTimeLocation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/location/RealTimeLocation;->deleteListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/location/RealTimeLocation;


# direct methods
.method constructor <init>(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocation$2;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 100
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation$2;->this$0:Lio/rong/imlib/location/RealTimeLocation;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/rong/imlib/location/RealTimeLocation;->access$002(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocationObserver;)Lio/rong/imlib/location/RealTimeLocationObserver;

    return-void
.end method
