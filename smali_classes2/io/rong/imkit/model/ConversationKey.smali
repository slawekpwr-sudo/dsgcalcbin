.class public final Lio/rong/imkit/model/ConversationKey;
.super Ljava/lang/Object;
.source "ConversationKey.java"


# static fields
.field public static final SEPARATOR:Ljava/lang/String; = "#@6RONG_CLOUD9@#"


# instance fields
.field private key:Ljava/lang/String;

.field private targetId:Ljava/lang/String;

.field private type:Lio/rong/imlib/model/Conversation$ConversationType;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static obtain(Ljava/lang/String;)Lio/rong/imkit/model/ConversationKey;
    .locals 4

    .line 40
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "#@6RONG_CLOUD9@#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 41
    new-instance v2, Lio/rong/imkit/model/ConversationKey;

    invoke-direct {v2}, Lio/rong/imkit/model/ConversationKey;-><init>()V

    .line 43
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 44
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 45
    aget-object v0, p0, v0

    invoke-virtual {v2, v0}, Lio/rong/imkit/model/ConversationKey;->setTargetId(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 48
    :try_start_0
    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lio/rong/imlib/model/Conversation$ConversationType;->setValue(I)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p0

    invoke-virtual {v2, p0}, Lio/rong/imkit/model/ConversationKey;->setType(Lio/rong/imlib/model/Conversation$ConversationType;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    const-string p0, "ConversationKey "

    const-string v0, "NumberFormatException"

    .line 50
    invoke-static {p0, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object v1
.end method

.method public static obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imkit/model/ConversationKey;
    .locals 2

    .line 27
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 28
    new-instance v0, Lio/rong/imkit/model/ConversationKey;

    invoke-direct {v0}, Lio/rong/imkit/model/ConversationKey;-><init>()V

    .line 29
    invoke-virtual {v0, p0}, Lio/rong/imkit/model/ConversationKey;->setTargetId(Ljava/lang/String;)V

    .line 30
    invoke-virtual {v0, p1}, Lio/rong/imkit/model/ConversationKey;->setType(Lio/rong/imlib/model/Conversation$ConversationType;)V

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "#@6RONG_CLOUD9@#"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lio/rong/imkit/model/ConversationKey;->setKey(Ljava/lang/String;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lio/rong/imkit/model/ConversationKey;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lio/rong/imkit/model/ConversationKey;->targetId:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 79
    iget-object v0, p0, Lio/rong/imkit/model/ConversationKey;->type:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lio/rong/imkit/model/ConversationKey;->key:Ljava/lang/String;

    return-void
.end method

.method public setTargetId(Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lio/rong/imkit/model/ConversationKey;->targetId:Ljava/lang/String;

    return-void
.end method

.method public setType(Lio/rong/imlib/model/Conversation$ConversationType;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lio/rong/imkit/model/ConversationKey;->type:Lio/rong/imlib/model/Conversation$ConversationType;

    return-void
.end method
