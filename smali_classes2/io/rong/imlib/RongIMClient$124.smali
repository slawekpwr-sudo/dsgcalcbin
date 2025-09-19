.class final Lio/rong/imlib/RongIMClient$124;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Lio/rong/common/fwlog/FwLog$ILogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->setRCLogInfoListener(Lio/rong/imlib/RongIMClient$RCLogInfoListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$listener:Lio/rong/imlib/RongIMClient$RCLogInfoListener;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$RCLogInfoListener;)V
    .locals 0

    .line 8595
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$124;->val$listener:Lio/rong/imlib/RongIMClient$RCLogInfoListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLogEvent(Ljava/lang/String;)V
    .locals 1

    .line 8598
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$124;->val$listener:Lio/rong/imlib/RongIMClient$RCLogInfoListener;

    invoke-interface {v0, p1}, Lio/rong/imlib/RongIMClient$RCLogInfoListener;->onRCLogInfoOccurred(Ljava/lang/String;)V

    return-void
.end method
