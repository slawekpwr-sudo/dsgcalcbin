.class public abstract Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.super Ljava/lang/Object;
.source "IContainerItemProvider.java"

# interfaces
.implements Lio/rong/imkit/widget/provider/IContainerItemProvider;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/provider/IContainerItemProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "MessageProvider"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Lio/rong/imlib/model/MessageContent;",
        ">",
        "Ljava/lang/Object;",
        "Lio/rong/imkit/widget/provider/IContainerItemProvider<",
        "Lio/rong/imkit/model/UIMessage;",
        ">;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final bindView(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
    .locals 1

    .line 60
    invoke-virtual {p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public abstract bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "ITK;",
            "Lio/rong/imkit/model/UIMessage;",
            ")V"
        }
    .end annotation
.end method

.method public bridge synthetic bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0

    .line 47
    check-cast p3, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {p0, p1, p2, p3}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;->bindView(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 161
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getContentSummary(Landroid/content/Context;Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TK;)",
            "Landroid/text/Spannable;"
        }
    .end annotation

    .line 80
    invoke-virtual {p0, p2}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;->getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public abstract getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Landroid/text/Spannable;"
        }
    .end annotation
.end method

.method public getPushContent(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Ljava/lang/String;
    .locals 3

    .line 173
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 175
    invoke-virtual {p2}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, ""

    .line 177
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

.method public getSummary(Lio/rong/imkit/model/UIMessage;)Landroid/text/Spannable;
    .locals 0

    .line 91
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;->getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public abstract onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "ITK;",
            "Lio/rong/imkit/model/UIMessage;",
            ")V"
        }
    .end annotation
.end method

.method public onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "ITK;",
            "Lio/rong/imkit/model/UIMessage;",
            ")V"
        }
    .end annotation

    .line 122
    invoke-static {}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->getInstance()Lio/rong/imkit/RongMessageItemLongClickActionManager;

    move-result-object p3

    invoke-virtual {p3, p4}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->getMessageItemLongClickActions(Lio/rong/imkit/model/UIMessage;)Ljava/util/List;

    move-result-object v2

    .line 124
    new-instance p3, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$1;

    invoke-direct {p3, p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$1;-><init>(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    invoke-static {v2, p3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 131
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 132
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    .line 133
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1, v3}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->getTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 136
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {p3, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [Ljava/lang/String;

    invoke-static {v0, p3}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p3

    new-instance v6, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;

    move-object v0, v6

    move-object v1, p0

    move-object v3, p1

    move-object v4, p4

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$2;-><init>(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;Ljava/util/List;Landroid/view/View;Lio/rong/imkit/model/UIMessage;I)V

    invoke-virtual {p3, v6}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 143
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    return-void
.end method

.method public onItemLongClickAction(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method
