.class Lio/rong/imlib/RongIMClient$123$5;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$123;->onParticipantsJoin(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$123;

.field final synthetic val$userId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$123;Ljava/lang/String;)V
    .locals 0

    .line 8392
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$123$5;->this$1:Lio/rong/imlib/RongIMClient$123;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$123$5;->val$userId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 8395
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$123$5;->this$1:Lio/rong/imlib/RongIMClient$123;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$123;->val$listener:Lio/rong/imlib/RongIMClient$RealTimeLocationListener;

    if-eqz v0, :cond_0

    .line 8396
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$123$5;->this$1:Lio/rong/imlib/RongIMClient$123;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$123;->val$listener:Lio/rong/imlib/RongIMClient$RealTimeLocationListener;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$123$5;->val$userId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lio/rong/imlib/RongIMClient$RealTimeLocationListener;->onParticipantsJoin(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
