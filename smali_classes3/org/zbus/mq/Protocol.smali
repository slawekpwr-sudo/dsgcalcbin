.class public Lorg/zbus/mq/Protocol;
.super Ljava/lang/Object;
.source "Protocol.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/mq/Protocol$ConsumerInfo;,
        Lorg/zbus/mq/Protocol$MqInfo;,
        Lorg/zbus/mq/Protocol$BrokerInfo;,
        Lorg/zbus/mq/Protocol$MqMode;
    }
.end annotation


# static fields
.field public static final AddKey:Ljava/lang/String; = "add_key"

.field public static final Auth:Ljava/lang/String; = "auth"

.field public static final Consume:Ljava/lang/String; = "consume"

.field public static final CreateMQ:Ljava/lang/String; = "create_mq"

.field public static final Data:Ljava/lang/String; = "data"

.field public static final Jquery:Ljava/lang/String; = "jquery"

.field public static final Produce:Ljava/lang/String; = "produce"

.field public static final QueryMQ:Ljava/lang/String; = "query_mq"

.field public static final RemoveKey:Ljava/lang/String; = "remove_key"

.field public static final RemoveMQ:Ljava/lang/String; = "remove_mq"

.field public static final Route:Ljava/lang/String; = "route"

.field public static final Test:Ljava/lang/String; = "test"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
