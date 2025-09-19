.class public Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
.super Ljava/lang/Object;
.source "ActionSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/ActionSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DialogBuilder"
.end annotation


# instance fields
.field dialog:Lcom/yanhua/femv2/ui/ActionSheet;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 250
    new-instance v0, Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    return-void
.end method


# virtual methods
.method public addCancelListener(Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 390
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->addCancelListener(Landroid/view/View$OnClickListener;)V

    return-object p0
.end method

.method public addSheet(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-static {v0, p1, p2}, Lcom/yanhua/femv2/ui/ActionSheet;->access$000(Lcom/yanhua/femv2/ui/ActionSheet;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-object p0
.end method

.method public create()Lcom/yanhua/femv2/ui/ActionSheet;
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ActionSheet;->access$100(Lcom/yanhua/femv2/ui/ActionSheet;)Lcom/yanhua/femv2/ui/ActionSheet;

    move-result-object v0

    return-object v0
.end method

.method public setCancel(Ljava/lang/String;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 270
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setCancel(Ljava/lang/String;)V

    return-object p0
.end method

.method public setCancelHeight(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setCancelHeight(I)V

    return-object p0
.end method

.method public setCancelTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setCancelTextColor(I)V

    return-object p0
.end method

.method public setCancelTextSize(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 300
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setCancelTextSize(I)V

    return-object p0
.end method

.method public setMargin(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setMargin(I)V

    return-object p0
.end method

.method public setSheetHeight(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setSheetHeight(I)V

    return-object p0
.end method

.method public setSheetTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setSheetTextColor(I)V

    return-object p0
.end method

.method public setSheetTextSize(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setSheetTextSize(I)V

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setTitle(Ljava/lang/String;)V

    return-object p0
.end method

.method public setTitleHeight(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setTitleHeight(I)V

    return-object p0
.end method

.method public setTitleTextColor(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setTitleTextColor(I)V

    return-object p0
.end method

.method public setTitleTextSize(I)Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;
    .locals 1

    .line 370
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ActionSheet$DialogBuilder;->dialog:Lcom/yanhua/femv2/ui/ActionSheet;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/ActionSheet;->setTitleTextSize(I)V

    return-object p0
.end method
