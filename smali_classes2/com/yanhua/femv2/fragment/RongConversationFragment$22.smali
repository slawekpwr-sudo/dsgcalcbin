.class Lcom/yanhua/femv2/fragment/RongConversationFragment$22;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->initFragment(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 939
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 956
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 957
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p1, v0}, Lio/rong/imkit/RongExtension;->setExtensionClickListener(Lio/rong/imkit/IExtensionClickListener;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 939
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 1

    .line 941
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3002(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 942
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 943
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 944
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->getInputEditText()Landroid/widget/EditText;

    move-result-object v0

    .line 945
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 946
    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 947
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 950
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p1, v0}, Lio/rong/imkit/RongExtension;->setExtensionClickListener(Lio/rong/imkit/IExtensionClickListener;)V

    :cond_1
    return-void
.end method
