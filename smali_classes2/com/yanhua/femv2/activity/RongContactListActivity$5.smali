.class Lcom/yanhua/femv2/activity/RongContactListActivity$5;
.super Ljava/lang/Object;
.source "RongContactListActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/RongContactListActivity;->setSearchEditTextChangeListener(Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V
    .locals 0

    .line 345
    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 356
    :try_start_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 357
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$300(Lcom/yanhua/femv2/activity/RongContactListActivity;)Ljava/util/List;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$500(Lcom/yanhua/femv2/activity/RongContactListActivity;Ljava/util/List;)Ljava/util/List;

    .line 358
    iget-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$000(Lcom/yanhua/femv2/activity/RongContactListActivity;)Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$300(Lcom/yanhua/femv2/activity/RongContactListActivity;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->resetData(Ljava/util/List;)V

    goto :goto_0

    .line 360
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    iget-object p3, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {p3}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$300(Lcom/yanhua/femv2/activity/RongContactListActivity;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p3, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$600(Lcom/yanhua/femv2/activity/RongContactListActivity;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 361
    iget-object p2, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$500(Lcom/yanhua/femv2/activity/RongContactListActivity;Ljava/util/List;)Ljava/util/List;

    .line 362
    iget-object p2, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$5;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$000(Lcom/yanhua/femv2/activity/RongContactListActivity;)Lcom/yanhua/femv2/adapter/RongContactListAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/RongContactListAdapter;->resetData(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 365
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
