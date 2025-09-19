.class Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;
.super Ljava/lang/Object;
.source "TextMessageProvider.java"

# interfaces
.implements Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->onItemLongClick(Landroid/view/View;ILio/rong/message/TextMessage;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

.field final synthetic val$array:Landroid/util/SparseArray;

.field final synthetic val$content:Lio/rong/message/TextMessage;

.field final synthetic val$message:Lio/rong/imkit/model/UIMessage;

.field final synthetic val$res:Landroid/content/res/Resources;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/view/View;Lio/rong/message/TextMessage;Landroid/util/SparseArray;Landroid/content/res/Resources;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$view:Landroid/view/View;

    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$content:Lio/rong/message/TextMessage;

    iput-object p4, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$array:Landroid/util/SparseArray;

    iput-object p5, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$res:Landroid/content/res/Resources;

    iput-object p6, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsItemClicked(I)V
    .locals 4

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 139
    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$content:Lio/rong/message/TextMessage;

    invoke-virtual {v1}, Lio/rong/message/TextMessage;->getContent()Ljava/lang/String;

    move-result-object v1

    .line 140
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$array:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 141
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$res:Landroid/content/res/Resources;

    const v3, 0x7f10023c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 142
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$view:Landroid/view/View;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->access$000(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    goto/16 :goto_0

    .line 143
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$res:Landroid/content/res/Resources;

    const v3, 0x7f100558

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 144
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->access$100(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 145
    :cond_1
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$res:Landroid/content/res/Resources;

    const v3, 0x7f10055b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 146
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->access$200(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V

    goto :goto_0

    .line 147
    :cond_2
    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$res:Landroid/content/res/Resources;

    const v3, 0x7f100302

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 148
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->access$300(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 149
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$res:Landroid/content/res/Resources;

    const v2, 0x7f100303

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 150
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->access$400(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Lio/rong/imkit/model/UIMessage;)V

    goto :goto_0

    .line 151
    :cond_4
    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$res:Landroid/content/res/Resources;

    const v2, 0x7f100567

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 152
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->this$0:Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;->val$message:Lio/rong/imkit/model/UIMessage;

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->access$500(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V

    :cond_5
    :goto_0
    return-void
.end method
