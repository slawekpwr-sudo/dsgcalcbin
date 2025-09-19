.class public abstract Lorg/zbus/mq/disk/MessageQueue;
.super Ljava/util/AbstractQueue;
.source "MessageQueue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractQueue<",
        "Lorg/zbus/net/http/Message;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/util/AbstractQueue;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getAccessToken()Ljava/lang/String;
.end method

.method public abstract getCreator()Ljava/lang/String;
.end method

.method public abstract getMasterMq()Ljava/lang/String;
.end method

.method public abstract setAccessToken(Ljava/lang/String;)V
.end method

.method public abstract setCreator(Ljava/lang/String;)V
.end method

.method public abstract setMasterMq(Ljava/lang/String;)V
.end method
