.class public Lio/rong/imkit/RongMessageItemLongClickActionManager;
.super Ljava/lang/Object;
.source "RongMessageItemLongClickActionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/RongMessageItemLongClickActionManager$Holder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private messageItemLongClickActions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/widget/provider/MessageItemLongClickAction;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    const-class v0, Lio/rong/imkit/RongMessageItemLongClickActionManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/RongMessageItemLongClickActionManager$1;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lio/rong/imkit/RongMessageItemLongClickActionManager;-><init>()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 33
    sget-object v0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lio/rong/imkit/RongMessageItemLongClickActionManager;Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Ljava/lang/String;
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->getPushContent(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getInstance()Lio/rong/imkit/RongMessageItemLongClickActionManager;
    .locals 1

    .line 42
    sget-object v0, Lio/rong/imkit/RongMessageItemLongClickActionManager$Holder;->instance:Lio/rong/imkit/RongMessageItemLongClickActionManager;

    return-object v0
.end method

.method private getPushContent(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Ljava/lang/String;
    .locals 3

    .line 197
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 199
    invoke-virtual {p2}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, ""

    .line 201
    :goto_0
    sget v0, Lio/rong/imkit/R$string;->rc_user_recalled_message:I

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private initCommonMessageItemLongClickActions()V
    .locals 2

    .line 97
    new-instance v0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    invoke-direct {v0}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;-><init>()V

    sget v1, Lio/rong/imkit/R$string;->rc_dialog_item_message_copy:I

    .line 98
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->titleResId(I)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/RongMessageItemLongClickActionManager$2;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongMessageItemLongClickActionManager$2;-><init>(Lio/rong/imkit/RongMessageItemLongClickActionManager;)V

    .line 99
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->actionListener(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/RongMessageItemLongClickActionManager$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongMessageItemLongClickActionManager$1;-><init>(Lio/rong/imkit/RongMessageItemLongClickActionManager;)V

    .line 111
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->showFilter(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->build()Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    move-result-object v0

    .line 118
    invoke-virtual {p0, v0}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->addMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V

    .line 120
    new-instance v0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    invoke-direct {v0}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;-><init>()V

    sget v1, Lio/rong/imkit/R$string;->rc_dialog_item_message_recall:I

    .line 121
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->titleResId(I)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/RongMessageItemLongClickActionManager$4;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongMessageItemLongClickActionManager$4;-><init>(Lio/rong/imkit/RongMessageItemLongClickActionManager;)V

    .line 122
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->actionListener(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/RongMessageItemLongClickActionManager$3;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongMessageItemLongClickActionManager$3;-><init>(Lio/rong/imkit/RongMessageItemLongClickActionManager;)V

    .line 129
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->showFilter(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object v0

    .line 170
    invoke-virtual {v0}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->build()Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    move-result-object v0

    .line 171
    invoke-virtual {p0, v0}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->addMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V

    .line 173
    new-instance v0, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    invoke-direct {v0}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;-><init>()V

    sget v1, Lio/rong/imkit/R$string;->rc_dialog_item_message_delete:I

    .line 174
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->titleResId(I)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/RongMessageItemLongClickActionManager$5;

    invoke-direct {v1, p0}, Lio/rong/imkit/RongMessageItemLongClickActionManager$5;-><init>(Lio/rong/imkit/RongMessageItemLongClickActionManager;)V

    .line 175
    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->actionListener(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object v0

    .line 189
    invoke-virtual {v0}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->build()Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    move-result-object v0

    .line 190
    invoke-virtual {p0, v0}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->addMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V

    return-void
.end method


# virtual methods
.method public addMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V
    .locals 1

    const/4 v0, -0x1

    .line 62
    invoke-virtual {p0, p1, v0}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->addMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;I)V

    return-void
.end method

.method public addMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;I)V
    .locals 1

    .line 66
    iget-object v0, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    if-gez p2, :cond_1

    .line 70
    iget-object p2, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 72
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    invoke-interface {v0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public getMessageItemLongClickActions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imkit/widget/provider/MessageItemLongClickAction;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    return-object v0
.end method

.method public getMessageItemLongClickActions(Lio/rong/imkit/model/UIMessage;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imkit/model/UIMessage;",
            ")",
            "Ljava/util/List<",
            "Lio/rong/imkit/widget/provider/MessageItemLongClickAction;",
            ">;"
        }
    .end annotation

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 88
    iget-object v1, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    .line 89
    invoke-virtual {v2, p1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->filter(Lio/rong/imkit/model/UIMessage;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 90
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public init()V
    .locals 1

    .line 51
    iget-object v0, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    .line 53
    invoke-direct {p0}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->initCommonMessageItemLongClickActions()V

    :cond_0
    return-void
.end method

.method public removeMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V
    .locals 1

    .line 77
    iget-object v0, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager;->messageItemLongClickActions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
