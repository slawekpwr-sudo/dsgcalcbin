.class public Lorg/zbus/mq/Protocol$MqInfo;
.super Ljava/lang/Object;
.source "Protocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/mq/Protocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MqInfo"
.end annotation


# instance fields
.field public consumerCount:I

.field public consumerInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zbus/mq/Protocol$ConsumerInfo;",
            ">;"
        }
    .end annotation
.end field

.field public creator:Ljava/lang/String;

.field public lastUpdateTime:J

.field public mode:I

.field public name:Ljava/lang/String;

.field public unconsumedMsgCount:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/Protocol$MqInfo;->consumerInfoList:Ljava/util/List;

    return-void
.end method
