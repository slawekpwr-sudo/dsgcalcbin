.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showEditTextDialog(ILjava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Landroid/widget/EditText;I)V
    .locals 0

    .line 678
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->val$input:Landroid/widget/EditText;

    iput p3, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->val$type:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 681
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 682
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 683
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const v1, 0x7f100588

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 686
    :cond_0
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->val$type:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 721
    :pswitch_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$4;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$4;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;Ljava/lang/String;)V

    const-string v2, "13"

    invoke-static {v0, v2, p1, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$700(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 710
    :pswitch_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$3;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;Ljava/lang/String;)V

    const-string v2, "12"

    invoke-static {v0, v2, p1, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$700(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 699
    :pswitch_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$2;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$2;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;Ljava/lang/String;)V

    const-string v2, "11"

    invoke-static {v0, v2, p1, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$700(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 688
    :pswitch_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11$1;-><init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$11;Ljava/lang/String;)V

    const-string v2, "10"

    invoke-static {v0, v2, p1, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$700(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
