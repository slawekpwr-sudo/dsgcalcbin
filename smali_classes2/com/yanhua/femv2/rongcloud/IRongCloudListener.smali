.class public interface abstract Lcom/yanhua/femv2/rongcloud/IRongCloudListener;
.super Ljava/lang/Object;
.source "IRongCloudListener.java"


# static fields
.field public static final TYPE_CLEAR_CONVERSATION:I = 0x5

.field public static final TYPE_CONNECT:I = 0x1

.field public static final TYPE_CONNECT_STATUS:I = 0x2

.field public static final TYPE_CONVERSATION:I = 0x3

.field public static final TYPE_CONVERSATION_LIST:I = 0x4

.field public static final TYPE_HISTORY_MESSAGE:I = 0x7

.field public static final TYPE_LATEST_MESSAGE:I = 0x8

.field public static final TYPE_SEND_MESSAGE:I = 0x6

.field public static final TYPE_UNREAD_MESSAGE:I = 0x9

.field public static final TYPE_UPLOAD_FILE:I = 0xa


# virtual methods
.method public abstract onError(ILjava/lang/String;Lio/rong/imlib/model/Message;)V
.end method

.method public abstract onFail(ILjava/lang/Object;)V
.end method

.method public abstract onMessage(Lio/rong/imlib/model/Message;IZ)V
.end method

.method public abstract onSuccess(ILjava/lang/Object;Ljava/lang/Object;)V
.end method
