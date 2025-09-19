.class Lio/rong/imkit/widget/adapter/MessageListAdapter$1;
.super Ljava/lang/Object;
.source "MessageListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/adapter/MessageListAdapter;->bindViewClickEvent(Landroid/view/View;Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

.field final synthetic val$data:Lio/rong/imkit/model/UIMessage;

.field final synthetic val$holder:Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;Lio/rong/imkit/model/UIMessage;Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    iput-object p2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->val$data:Lio/rong/imkit/model/UIMessage;

    iput-object p3, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->val$holder:Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 253
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->isShowCheckbox()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 254
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->isChecked()Z

    move-result p1

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    .line 255
    iget-object v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$000(Lio/rong/imkit/widget/adapter/MessageListAdapter;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCheckedMessage()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$000(Lio/rong/imkit/widget/adapter/MessageListAdapter;)I

    move-result v2

    if-lt v1, v2, :cond_1

    if-eqz p1, :cond_1

    .line 256
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$100(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 257
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$100(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;

    move-result-object p1

    invoke-interface {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;->onSelectedCountDidExceed()V

    :cond_0
    return-void

    .line 261
    :cond_1
    iget-object v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->val$data:Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1, p1}, Lio/rong/imkit/model/UIMessage;->setChecked(Z)V

    .line 262
    iget-object v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->val$holder:Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;

    iget-object v1, v1, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->message_check:Landroid/widget/CheckBox;

    invoke-virtual {v1, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 263
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$200(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 264
    iget-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-static {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->access$200(Lio/rong/imkit/widget/adapter/MessageListAdapter;)Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$1;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCheckedMessage()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;->onCheckedEnable(Z)V

    :cond_3
    return-void
.end method
