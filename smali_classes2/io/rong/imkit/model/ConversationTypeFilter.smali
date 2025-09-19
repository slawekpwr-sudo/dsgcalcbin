.class public Lio/rong/imkit/model/ConversationTypeFilter;
.super Ljava/lang/Object;
.source "ConversationTypeFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/model/ConversationTypeFilter$Level;
    }
.end annotation


# instance fields
.field mLevel:Lio/rong/imkit/model/ConversationTypeFilter$Level;

.field mTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mTypes:Ljava/util/List;

    .line 45
    sget-object v0, Lio/rong/imkit/model/ConversationTypeFilter$Level;->ALL:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    iput-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mLevel:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    return-void
.end method

.method private constructor <init>(Lio/rong/imkit/model/ConversationTypeFilter$Level;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mTypes:Ljava/util/List;

    .line 49
    iput-object p1, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mLevel:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    return-void
.end method

.method private varargs constructor <init>([Lio/rong/imlib/model/Conversation$ConversationType;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mTypes:Ljava/util/List;

    .line 40
    iget-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mTypes:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 41
    sget-object p1, Lio/rong/imkit/model/ConversationTypeFilter$Level;->CONVERSATION_TYPE:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    iput-object p1, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mLevel:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    return-void
.end method

.method public static obtain()Lio/rong/imkit/model/ConversationTypeFilter;
    .locals 1

    .line 35
    new-instance v0, Lio/rong/imkit/model/ConversationTypeFilter;

    invoke-direct {v0}, Lio/rong/imkit/model/ConversationTypeFilter;-><init>()V

    return-object v0
.end method

.method public static obtain(Lio/rong/imkit/model/ConversationTypeFilter$Level;)Lio/rong/imkit/model/ConversationTypeFilter;
    .locals 1

    .line 31
    new-instance v0, Lio/rong/imkit/model/ConversationTypeFilter;

    invoke-direct {v0, p0}, Lio/rong/imkit/model/ConversationTypeFilter;-><init>(Lio/rong/imkit/model/ConversationTypeFilter$Level;)V

    return-object v0
.end method

.method public static varargs obtain([Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imkit/model/ConversationTypeFilter;
    .locals 1

    .line 27
    new-instance v0, Lio/rong/imkit/model/ConversationTypeFilter;

    invoke-direct {v0, p0}, Lio/rong/imkit/model/ConversationTypeFilter;-><init>([Lio/rong/imlib/model/Conversation$ConversationType;)V

    return-object v0
.end method


# virtual methods
.method public getConversationTypeList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mTypes:Ljava/util/List;

    return-object v0
.end method

.method public getLevel()Lio/rong/imkit/model/ConversationTypeFilter$Level;
    .locals 1

    .line 53
    iget-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mLevel:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    return-object v0
.end method

.method public hasFilter(Lio/rong/imlib/model/Message;)Z
    .locals 4

    .line 62
    iget-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mLevel:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    sget-object v1, Lio/rong/imkit/model/ConversationTypeFilter$Level;->ALL:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    return v2

    .line 65
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mLevel:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    sget-object v1, Lio/rong/imkit/model/ConversationTypeFilter$Level;->CONVERSATION_TYPE:Lio/rong/imkit/model/ConversationTypeFilter$Level;

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    .line 66
    iget-object v0, p0, Lio/rong/imkit/model/ConversationTypeFilter;->mTypes:Ljava/util/List;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v2

    :cond_1
    return v3
.end method
