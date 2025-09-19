.class public Lcom/yanhua/femv2/activity/MainActivity_ViewBinding;
.super Ljava/lang/Object;
.source "MainActivity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/yanhua/femv2/activity/MainActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;)V
    .locals 1

    .line 21
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/MainActivity_ViewBinding;-><init>(Lcom/yanhua/femv2/activity/MainActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;Landroid/view/View;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/MainActivity;

    .line 28
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0904b0

    const-string v2, "field \'tool_layout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->tool_layout:Landroid/widget/LinearLayout;

    .line 29
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f0904af

    const-string v2, "field \'tool_img\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->tool_img:Landroid/widget/ImageView;

    .line 30
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0904b1

    const-string v2, "field \'tool_tv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->tool_tv:Landroid/widget/TextView;

    .line 31
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f09047d

    const-string v2, "field \'tech_circle_layout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_layout:Landroid/widget/LinearLayout;

    .line 32
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09027e

    const-string v2, "field \'new_friend_unread_tv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->new_friend_unread_tv:Landroid/widget/TextView;

    .line 33
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09047c

    const-string v2, "field \'tech_circle_img\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_img:Landroid/widget/ImageView;

    .line 34
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09047e

    const-string v2, "field \'tech_circle_tv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_tv:Landroid/widget/TextView;

    .line 35
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f09025f

    const-string v2, "field \'message_layout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->message_layout:Landroid/widget/LinearLayout;

    .line 36
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0904f2

    const-string v2, "field \'unread_tv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->unread_tv:Landroid/widget/TextView;

    .line 37
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09025e

    const-string v2, "field \'message_img\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->message_img:Landroid/widget/ImageView;

    .line 38
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090260

    const-string v2, "field \'message_tv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->message_tv:Landroid/widget/TextView;

    .line 39
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090226

    const-string v2, "field \'learning_img\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->learning_img:Landroid/widget/ImageView;

    .line 40
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090229

    const-string v2, "field \'learning_tv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->learning_tv:Landroid/widget/TextView;

    .line 41
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0904fd

    const-string v2, "field \'user_info_layout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->user_info_layout:Landroid/widget/LinearLayout;

    .line 42
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f0904fc

    const-string v2, "field \'user_info_img\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->user_info_img:Landroid/widget/ImageView;

    .line 43
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0904ff

    const-string v2, "field \'user_info_tv\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->user_info_tv:Landroid/widget/TextView;

    const v0, 0x7f0904fe

    const-string v1, "field \'user_info_red_point\'"

    .line 44
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p1, Lcom/yanhua/femv2/activity/MainActivity;->user_info_red_point:Landroid/view/View;

    const v0, 0x7f090228

    const-string v1, "field \'learning_red_point\'"

    .line 45
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p1, Lcom/yanhua/femv2/activity/MainActivity;->learning_red_point:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/MainActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 53
    iput-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity_ViewBinding;->target:Lcom/yanhua/femv2/activity/MainActivity;

    .line 55
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->tool_layout:Landroid/widget/LinearLayout;

    .line 56
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->tool_img:Landroid/widget/ImageView;

    .line 57
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->tool_tv:Landroid/widget/TextView;

    .line 58
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_layout:Landroid/widget/LinearLayout;

    .line 59
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->new_friend_unread_tv:Landroid/widget/TextView;

    .line 60
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_img:Landroid/widget/ImageView;

    .line 61
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_tv:Landroid/widget/TextView;

    .line 62
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->message_layout:Landroid/widget/LinearLayout;

    .line 63
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->unread_tv:Landroid/widget/TextView;

    .line 64
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->message_img:Landroid/widget/ImageView;

    .line 65
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->message_tv:Landroid/widget/TextView;

    .line 66
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->learning_img:Landroid/widget/ImageView;

    .line 67
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->learning_tv:Landroid/widget/TextView;

    .line 68
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_layout:Landroid/widget/LinearLayout;

    .line 69
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_img:Landroid/widget/ImageView;

    .line 70
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_tv:Landroid/widget/TextView;

    .line 71
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_red_point:Landroid/view/View;

    .line 72
    iput-object v1, v0, Lcom/yanhua/femv2/activity/MainActivity;->learning_red_point:Landroid/view/View;

    return-void

    .line 52
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
