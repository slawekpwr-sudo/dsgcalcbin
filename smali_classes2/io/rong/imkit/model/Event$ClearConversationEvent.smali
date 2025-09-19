.class public Lio/rong/imkit/model/Event$ClearConversationEvent;
.super Ljava/lang/Object;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/model/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClearConversationEvent"
.end annotation


# instance fields
.field private typeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 800
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 801
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/model/Event$ClearConversationEvent;->typeList:Ljava/util/List;

    return-void
.end method

.method public static varargs obtain([Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imkit/model/Event$ClearConversationEvent;
    .locals 1

    .line 804
    new-instance v0, Lio/rong/imkit/model/Event$ClearConversationEvent;

    invoke-direct {v0}, Lio/rong/imkit/model/Event$ClearConversationEvent;-><init>()V

    .line 805
    invoke-virtual {v0, p0}, Lio/rong/imkit/model/Event$ClearConversationEvent;->setTypes([Lio/rong/imlib/model/Conversation$ConversationType;)V

    return-object v0
.end method


# virtual methods
.method public getTypes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            ">;"
        }
    .end annotation

    .line 819
    iget-object v0, p0, Lio/rong/imkit/model/Event$ClearConversationEvent;->typeList:Ljava/util/List;

    return-object v0
.end method

.method public setTypes([Lio/rong/imlib/model/Conversation$ConversationType;)V
    .locals 4

    if-eqz p1, :cond_1

    .line 810
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    .line 812
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/model/Event$ClearConversationEvent;->typeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 813
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 814
    iget-object v3, p0, Lio/rong/imkit/model/Event$ClearConversationEvent;->typeList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
