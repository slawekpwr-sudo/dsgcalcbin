.class Lcom/yanhua/femv2/activity/FileManagerActivity$1;
.super Ljava/lang/Object;
.source "FileManagerActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FileManagerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FileManagerActivity;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 137
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$000(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 138
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$100(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    return-void

    .line 141
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$300(Lcom/yanhua/femv2/activity/FileManagerActivity;)Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$202(Lcom/yanhua/femv2/activity/FileManagerActivity;Ljava/io/File;)Ljava/io/File;

    .line 142
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$100(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    .line 144
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$200(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 147
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$200(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$400(Lcom/yanhua/femv2/activity/FileManagerActivity;Ljava/lang/String;)V

    .line 148
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$500(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    goto :goto_0

    .line 149
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$600(Lcom/yanhua/femv2/activity/FileManagerActivity;)I

    move-result p1

    if-nez p1, :cond_2

    .line 150
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$000(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/FileManagerActivity;->access$200(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;->this$0:Lcom/yanhua/femv2/activity/FileManagerActivity;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/FileManagerActivity;->onOkBtn(Landroid/view/View;)V

    :cond_2
    :goto_0
    return-void
.end method
