.class public Lio/rong/imkit/utilities/ExtensionHistoryUtil;
.super Ljava/lang/Object;
.source "ExtensionHistoryUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;
    }
.end annotation


# static fields
.field private static final EMOJI_POS:Ljava/lang/String; = "EMOJI_POS"

.field private static final EXTENSION_BAR_STATE:Ljava/lang/String; = "EXTENSION_BAR_STATE"

.field private static enableHistory:Z

.field private static sExceptConversationTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->sExceptConversationTypes:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addExceptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)V
    .locals 1

    .line 32
    sget-object v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->sExceptConversationTypes:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static getEmojiPosition(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 43
    sget-boolean v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->enableHistory:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "RongKitConfig"

    .line 45
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "EMOJI_POS"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getExtensionBarState(Landroid/content/Context;Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;
    .locals 1

    .line 57
    sget-boolean v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->enableHistory:Z

    if-eqz v0, :cond_1

    sget-object v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->sExceptConversationTypes:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    const-string v0, "RongKitConfig"

    .line 60
    invoke-virtual {p0, v0, p2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 61
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "EXTENSION_BAR_STATE"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->NORMAL:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    invoke-virtual {p2}, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 62
    invoke-static {p0}, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->valueOf(Ljava/lang/String;)Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    move-result-object p0

    return-object p0

    .line 58
    :cond_1
    :goto_0
    sget-object p0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->NORMAL:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    return-object p0
.end method

.method public static setEmojiPosition(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    .line 36
    sget-boolean v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->enableHistory:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "RongKitConfig"

    .line 37
    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 38
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "EMOJI_POS"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method public static setEnableHistory(Z)V
    .locals 0

    .line 23
    sput-boolean p0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->enableHistory:Z

    return-void
.end method

.method public static setExtensionBarState(Landroid/content/Context;Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;)V
    .locals 1

    .line 50
    sget-boolean v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->enableHistory:Z

    if-eqz v0, :cond_0

    sget-object v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil;->sExceptConversationTypes:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x0

    const-string v0, "RongKitConfig"

    .line 51
    invoke-virtual {p0, v0, p2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 52
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "EXTENSION_BAR_STATE"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method
