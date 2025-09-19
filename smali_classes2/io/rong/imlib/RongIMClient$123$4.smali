.class Lio/rong/imlib/RongIMClient$123$4;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$123;->onReceiveLocationWithType(DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$123;

.field final synthetic val$latitude:D

.field final synthetic val$longitude:D

.field final synthetic val$type:Lio/rong/imlib/location/RealTimeLocationType;

.field final synthetic val$userId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$123;DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V
    .locals 0

    .line 8380
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$123$4;->this$1:Lio/rong/imlib/RongIMClient$123;

    iput-wide p2, p0, Lio/rong/imlib/RongIMClient$123$4;->val$latitude:D

    iput-wide p4, p0, Lio/rong/imlib/RongIMClient$123$4;->val$longitude:D

    iput-object p6, p0, Lio/rong/imlib/RongIMClient$123$4;->val$type:Lio/rong/imlib/location/RealTimeLocationType;

    iput-object p7, p0, Lio/rong/imlib/RongIMClient$123$4;->val$userId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 8383
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$123$4;->this$1:Lio/rong/imlib/RongIMClient$123;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$123;->val$listener:Lio/rong/imlib/RongIMClient$RealTimeLocationListener;

    if-eqz v0, :cond_0

    .line 8384
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$123$4;->this$1:Lio/rong/imlib/RongIMClient$123;

    iget-object v1, v0, Lio/rong/imlib/RongIMClient$123;->val$listener:Lio/rong/imlib/RongIMClient$RealTimeLocationListener;

    iget-wide v2, p0, Lio/rong/imlib/RongIMClient$123$4;->val$latitude:D

    iget-wide v4, p0, Lio/rong/imlib/RongIMClient$123$4;->val$longitude:D

    iget-object v6, p0, Lio/rong/imlib/RongIMClient$123$4;->val$type:Lio/rong/imlib/location/RealTimeLocationType;

    iget-object v7, p0, Lio/rong/imlib/RongIMClient$123$4;->val$userId:Ljava/lang/String;

    invoke-interface/range {v1 .. v7}, Lio/rong/imlib/RongIMClient$RealTimeLocationListener;->onReceiveLocationWithType(DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
