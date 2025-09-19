.class public Lio/rong/imkit/mention/RongMentionManager;
.super Ljava/lang/Object;
.source "RongMentionManager.java"

# interfaces
.implements Lio/rong/imkit/mention/ITextInputListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/mention/RongMentionManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "RongMentionManager"


# instance fields
.field private mGroupMembersProvider:Lio/rong/imkit/RongIM$IGroupMembersProvider;

.field private mMentionedInputListener:Lio/rong/imkit/mention/IMentionedInputListener;

.field private stack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lio/rong/imkit/mention/MentionInstance;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/mention/RongMentionManager$1;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lio/rong/imkit/mention/RongMentionManager;-><init>()V

    return-void
.end method

.method private addMentionedMember(Lio/rong/imlib/model/UserInfo;I)V
    .locals 7

    .line 112
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 113
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/mention/MentionInstance;

    .line 114
    iget-object v1, v0, Lio/rong/imkit/mention/MentionInstance;->inputEditText:Landroid/widget/EditText;

    if-eqz p1, :cond_3

    if-eqz v1, :cond_3

    const-string v2, " "

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    if-nez p2, :cond_0

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "@"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 118
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    .line 119
    invoke-virtual {v1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v4

    .line 121
    iget-object v5, v0, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-direct {p0, v4, v5}, Lio/rong/imkit/mention/RongMentionManager;->getBrokenMentionedBlock(ILjava/util/List;)Lio/rong/imkit/mention/MentionBlock;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 123
    iget-object v6, v0, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 126
    :cond_1
    new-instance v5, Lio/rong/imkit/mention/MentionBlock;

    invoke-direct {v5}, Lio/rong/imkit/mention/MentionBlock;-><init>()V

    .line 127
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lio/rong/imkit/mention/MentionBlock;->userId:Ljava/lang/String;

    const/4 v6, 0x0

    .line 128
    iput-boolean v6, v5, Lio/rong/imkit/mention/MentionBlock;->offset:Z

    .line 129
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v5, Lio/rong/imkit/mention/MentionBlock;->name:Ljava/lang/String;

    const/4 p1, 0x1

    if-ne p2, p1, :cond_2

    add-int/lit8 p2, v4, -0x1

    .line 131
    iput p2, v5, Lio/rong/imkit/mention/MentionBlock;->start:I

    goto :goto_1

    .line 133
    :cond_2
    iput v4, v5, Lio/rong/imkit/mention/MentionBlock;->start:I

    :goto_1
    add-int/2addr v3, v4

    .line 135
    iput v3, v5, Lio/rong/imkit/mention/MentionBlock;->end:I

    .line 136
    iget-object p2, v0, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    invoke-virtual {v1}, Landroid/widget/EditText;->getEditableText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2, v4, v2}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    .line 139
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setSelection(I)V

    .line 140
    iput-boolean p1, v5, Lio/rong/imkit/mention/MentionBlock;->offset:Z

    :cond_3
    return-void
.end method

.method private getBrokenMentionedBlock(ILjava/util/List;)Lio/rong/imkit/mention/MentionBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lio/rong/imkit/mention/MentionBlock;",
            ">;)",
            "Lio/rong/imkit/mention/MentionBlock;"
        }
    .end annotation

    .line 147
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/mention/MentionBlock;

    .line 148
    iget-boolean v1, v0, Lio/rong/imkit/mention/MentionBlock;->offset:Z

    if-eqz v1, :cond_0

    iget v1, v0, Lio/rong/imkit/mention/MentionBlock;->end:I

    if-ge p1, v1, :cond_0

    iget v1, v0, Lio/rong/imkit/mention/MentionBlock;->start:I

    if-le p1, v1, :cond_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private getDeleteMentionedBlock(ILjava/util/List;)Lio/rong/imkit/mention/MentionBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lio/rong/imkit/mention/MentionBlock;",
            ">;)",
            "Lio/rong/imkit/mention/MentionBlock;"
        }
    .end annotation

    .line 168
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/mention/MentionBlock;

    .line 169
    iget v1, v0, Lio/rong/imkit/mention/MentionBlock;->end:I

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static getInstance()Lio/rong/imkit/mention/RongMentionManager;
    .locals 1

    .line 36
    sget-object v0, Lio/rong/imkit/mention/RongMentionManager$SingletonHolder;->sInstance:Lio/rong/imkit/mention/RongMentionManager;

    return-object v0
.end method

.method private offsetMentionedBlocks(IILjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lio/rong/imkit/mention/MentionBlock;",
            ">;)V"
        }
    .end annotation

    .line 157
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/mention/MentionBlock;

    .line 158
    iget v1, v0, Lio/rong/imkit/mention/MentionBlock;->start:I

    if-gt p1, v1, :cond_0

    iget-boolean v1, v0, Lio/rong/imkit/mention/MentionBlock;->offset:Z

    if-eqz v1, :cond_0

    .line 159
    iget v1, v0, Lio/rong/imkit/mention/MentionBlock;->start:I

    add-int/2addr v1, p2

    iput v1, v0, Lio/rong/imkit/mention/MentionBlock;->start:I

    .line 160
    iget v1, v0, Lio/rong/imkit/mention/MentionBlock;->end:I

    add-int/2addr v1, p2

    iput v1, v0, Lio/rong/imkit/mention/MentionBlock;->end:I

    :cond_0
    const/4 v1, 0x1

    .line 162
    iput-boolean v1, v0, Lio/rong/imkit/mention/MentionBlock;->offset:Z

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public createInstance(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Landroid/widget/EditText;)V
    .locals 2

    .line 40
    sget-object v0, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    const-string v1, "createInstance"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 43
    iget-object p2, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {p2}, Ljava/util/Stack;->size()I

    move-result p2

    if-lez p2, :cond_0

    .line 44
    iget-object p2, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {p2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/mention/MentionInstance;

    .line 45
    iget-object p2, p2, Lio/rong/imkit/mention/MentionInstance;->key:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 50
    :cond_0
    new-instance p2, Lio/rong/imkit/mention/MentionInstance;

    invoke-direct {p2}, Lio/rong/imkit/mention/MentionInstance;-><init>()V

    .line 51
    iput-object p1, p2, Lio/rong/imkit/mention/MentionInstance;->key:Ljava/lang/String;

    .line 52
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p2, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    .line 53
    iput-object p3, p2, Lio/rong/imkit/mention/MentionInstance;->inputEditText:Landroid/widget/EditText;

    .line 54
    iget-object p1, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {p1, p2}, Ljava/util/Stack;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public destroyInstance(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 3

    .line 58
    sget-object v0, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    const-string v1, "destroyInstance"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 60
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/mention/MentionInstance;

    .line 61
    iget-object v1, v0, Lio/rong/imkit/mention/MentionInstance;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 62
    iget-object p1, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    goto :goto_0

    .line 64
    :cond_0
    sget-object p1, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid MentionInstance : "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lio/rong/imkit/mention/MentionInstance;->key:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 67
    :cond_1
    sget-object p1, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    const-string p2, "Invalid MentionInstance."

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public getGroupMembersProvider()Lio/rong/imkit/RongIM$IGroupMembersProvider;
    .locals 1

    .line 276
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->mGroupMembersProvider:Lio/rong/imkit/RongIM$IGroupMembersProvider;

    return-object v0
.end method

.method public mentionMember(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 72
    sget-object v0, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mentionMember "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    if-eqz p1, :cond_4

    .line 75
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    .line 76
    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 80
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 81
    iget-object v1, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/mention/MentionInstance;

    if-eqz v1, :cond_3

    .line 82
    iget-object v1, v1, Lio/rong/imkit/mention/MentionInstance;->key:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 86
    :cond_1
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual {v0, p3}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    .line 88
    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne p1, v1, :cond_2

    .line 89
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getGroupUserInfoProvider()Lio/rong/imkit/RongIM$GroupUserInfoProvider;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 90
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongContext;->getGroupUserInfoProvider()Lio/rong/imkit/RongIM$GroupUserInfoProvider;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Lio/rong/imkit/RongIM$GroupUserInfoProvider;->getGroupUserInfo(Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/model/GroupUserInfo;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 91
    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string p3, ""

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 92
    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/UserInfo;->setName(Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x0

    .line 96
    invoke-direct {p0, v0, p1}, Lio/rong/imkit/mention/RongMentionManager;->addMentionedMember(Lio/rong/imlib/model/UserInfo;I)V

    return-void

    .line 83
    :cond_3
    :goto_0
    sget-object p1, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid mention instance : "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 77
    :cond_4
    :goto_1
    sget-object p1, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    const-string p2, "Illegal argument"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public mentionMember(Lio/rong/imlib/model/UserInfo;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 100
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 104
    invoke-direct {p0, p1, v0}, Lio/rong/imkit/mention/RongMentionManager;->addMentionedMember(Lio/rong/imlib/model/UserInfo;I)V

    return-void

    .line 101
    :cond_1
    :goto_0
    sget-object p1, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    const-string v0, "Invalid userInfo"

    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDeleteClick(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Landroid/widget/EditText;I)V
    .locals 3

    .line 254
    sget-object v0, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTextEdit "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-lez v0, :cond_0

    if-lez p4, :cond_0

    .line 257
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/mention/MentionInstance;

    .line 258
    iget-object v1, v0, Lio/rong/imkit/mention/MentionInstance;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 259
    iget-object p1, v0, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-direct {p0, p4, p1}, Lio/rong/imkit/mention/RongMentionManager;->getDeleteMentionedBlock(ILjava/util/List;)Lio/rong/imkit/mention/MentionBlock;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 261
    iget-object p2, v0, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 262
    iget-object p1, p1, Lio/rong/imkit/mention/MentionBlock;->name:Ljava/lang/String;

    .line 263
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int p1, p4, p1

    add-int/lit8 p1, p1, -0x1

    .line 264
    invoke-virtual {p3}, Landroid/widget/EditText;->getEditableText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2, p1, p4}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 265
    invoke-virtual {p3, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_0
    return-void
.end method

.method public onSendButtonClick()Lio/rong/imlib/model/MentionedInfo;
    .locals 6

    .line 236
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_2

    .line 237
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 238
    iget-object v2, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/mention/MentionInstance;

    .line 239
    iget-object v3, v2, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/mention/MentionBlock;

    .line 240
    iget-object v5, v4, Lio/rong/imkit/mention/MentionBlock;->userId:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 241
    iget-object v4, v4, Lio/rong/imkit/mention/MentionBlock;->userId:Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 244
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_2

    .line 245
    iget-object v2, v2, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 246
    new-instance v2, Lio/rong/imlib/model/MentionedInfo;

    sget-object v3, Lio/rong/imlib/model/MentionedInfo$MentionedType;->PART:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    invoke-direct {v2, v3, v0, v1}, Lio/rong/imlib/model/MentionedInfo;-><init>(Lio/rong/imlib/model/MentionedInfo$MentionedType;Ljava/util/List;Ljava/lang/String;)V

    return-object v2

    :cond_2
    return-object v1
.end method

.method public onTextEdit(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILjava/lang/String;)V
    .locals 6

    .line 188
    sget-object v0, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTextEdit "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 194
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/mention/RongMentionManager;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/mention/MentionInstance;

    .line 195
    iget-object v1, v0, Lio/rong/imkit/mention/MentionInstance;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 196
    sget-object p1, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    const-string p2, "onTextEdit ignore conversation."

    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 v1, 0x1

    if-ne p4, v1, :cond_5

    .line 201
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "@"

    const/4 v3, 0x0

    if-nez p3, :cond_2

    .line 205
    invoke-virtual {p5, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p5

    .line 206
    invoke-virtual {p5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    :cond_2
    add-int/lit8 v4, p3, -0x1

    .line 208
    invoke-virtual {p5, v4, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v5, p3, 0x1

    .line 209
    invoke-virtual {p5, p3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p5

    .line 210
    invoke-virtual {p5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_3

    const-string p5, "^[a-zA-Z]*"

    invoke-virtual {v4, p5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_3

    const-string p5, "^\\d+$"

    invoke-virtual {v4, p5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_5

    .line 214
    iget-object p5, p0, Lio/rong/imkit/mention/RongMentionManager;->mMentionedInputListener:Lio/rong/imkit/mention/IMentionedInputListener;

    if-eqz p5, :cond_4

    .line 215
    invoke-interface {p5, p1, p2}, Lio/rong/imkit/mention/IMentionedInputListener;->onMentionedInput(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_5

    .line 216
    :cond_4
    new-instance p5, Landroid/content/Intent;

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    const-class v2, Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-direct {p5, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 217
    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result p1

    const-string v1, "conversationType"

    invoke-virtual {p5, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "targetId"

    .line 218
    invoke-virtual {p5, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 219
    invoke-virtual {p5, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 220
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    invoke-virtual {p1, p5}, Lio/rong/imkit/RongContext;->startActivity(Landroid/content/Intent;)V

    .line 226
    :cond_5
    iget-object p1, v0, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-direct {p0, p3, p1}, Lio/rong/imkit/mention/RongMentionManager;->getBrokenMentionedBlock(ILjava/util/List;)Lio/rong/imkit/mention/MentionBlock;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 228
    iget-object p2, v0, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 231
    :cond_6
    iget-object p1, v0, Lio/rong/imkit/mention/MentionInstance;->mentionBlocks:Ljava/util/List;

    invoke-direct {p0, p3, p4, p1}, Lio/rong/imkit/mention/RongMentionManager;->offsetMentionedBlocks(IILjava/util/List;)V

    return-void

    .line 191
    :cond_7
    :goto_1
    sget-object p1, Lio/rong/imkit/mention/RongMentionManager;->TAG:Ljava/lang/String;

    const-string p2, "onTextEdit ignore."

    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setGroupMembersProvider(Lio/rong/imkit/RongIM$IGroupMembersProvider;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lio/rong/imkit/mention/RongMentionManager;->mGroupMembersProvider:Lio/rong/imkit/RongIM$IGroupMembersProvider;

    return-void
.end method

.method public setMentionedInputListener(Lio/rong/imkit/mention/IMentionedInputListener;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lio/rong/imkit/mention/RongMentionManager;->mMentionedInputListener:Lio/rong/imkit/mention/IMentionedInputListener;

    return-void
.end method
