.class public Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;
.super Ljava/lang/Object;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/model/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReadReceiptRequestEvent"
.end annotation


# instance fields
.field private messageUId:Ljava/lang/String;

.field private targetId:Ljava/lang/String;

.field private type:Lio/rong/imlib/model/Conversation$ConversationType;


# direct methods
.method public constructor <init>(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 895
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 896
    iput-object p1, p0, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->type:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 897
    iput-object p2, p0, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->targetId:Ljava/lang/String;

    .line 898
    iput-object p3, p0, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->messageUId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 884
    iget-object v0, p0, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->type:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method public getMessageUId()Ljava/lang/String;
    .locals 1

    .line 892
    iget-object v0, p0, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->messageUId:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 888
    iget-object v0, p0, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->targetId:Ljava/lang/String;

    return-object v0
.end method
