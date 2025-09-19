.class public Lcom/yanhua/action_sheet/ActionSheet;
.super Landroid/app/DialogFragment;
.source "ActionSheet.java"


# instance fields
.field private menuItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/action_sheet/MenuItem;",
            ">;"
        }
    .end annotation
.end field

.field private onClickListener:Lcom/yanhua/action_sheet/MenuItemOnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/action_sheet/ActionSheet;)Lcom/yanhua/action_sheet/MenuItemOnClickListener;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/yanhua/action_sheet/ActionSheet;->onClickListener:Lcom/yanhua/action_sheet/MenuItemOnClickListener;

    return-object p0
.end method


# virtual methods
.method public getMenuItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/action_sheet/MenuItem;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/yanhua/action_sheet/ActionSheet;->menuItems:Ljava/util/List;

    return-object v0
.end method

.method public getOnClickListener()Lcom/yanhua/action_sheet/MenuItemOnClickListener;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/yanhua/action_sheet/ActionSheet;->onClickListener:Lcom/yanhua/action_sheet/MenuItemOnClickListener;

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 48
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 55
    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 56
    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p3, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 58
    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    invoke-virtual {p3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p3

    sget v0, Lcom/yanhua/action_sheet/R$style;->menu_animation:I

    invoke-virtual {p3, v0}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 60
    sget p3, Lcom/yanhua/action_sheet/R$layout;->fragment_bottom_menu:I

    invoke-virtual {p1, p3, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 64
    sget p2, Lcom/yanhua/action_sheet/R$id;->tv_cancel:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 65
    new-instance p3, Lcom/yanhua/action_sheet/ActionSheet$1;

    invoke-direct {p3, p0}, Lcom/yanhua/action_sheet/ActionSheet$1;-><init>(Lcom/yanhua/action_sheet/ActionSheet;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    sget p2, Lcom/yanhua/action_sheet/R$id;->lv_menu:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    .line 76
    new-instance p3, Lcom/yanhua/action_sheet/MenuItemAdapter;

    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/action_sheet/ActionSheet;->menuItems:Ljava/util/List;

    invoke-direct {p3, v0, v1}, Lcom/yanhua/action_sheet/MenuItemAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 77
    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 78
    new-instance v0, Lcom/yanhua/action_sheet/ActionSheet$2;

    invoke-direct {v0, p0, p3}, Lcom/yanhua/action_sheet/ActionSheet$2;-><init>(Lcom/yanhua/action_sheet/ActionSheet;Lcom/yanhua/action_sheet/MenuItemAdapter;)V

    invoke-virtual {p2, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-object p1
.end method

.method public onStart()V
    .locals 3

    .line 91
    invoke-super {p0}, Landroid/app/DialogFragment;->onStart()V

    .line 94
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 95
    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 96
    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getDialog()Landroid/app/Dialog;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-virtual {v1, v0, v2}, Landroid/view/Window;->setLayout(II)V

    .line 99
    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/16 v1, 0x50

    .line 100
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 102
    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public onStop()V
    .locals 3

    .line 107
    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/action_sheet/ActionSheet;->getActivity()Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/yanhua/action_sheet/R$anim;->menu_disappear:I

    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 108
    invoke-super {p0}, Landroid/app/DialogFragment;->onStop()V

    return-void
.end method

.method public setMenuItems(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/action_sheet/MenuItem;",
            ">;)V"
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lcom/yanhua/action_sheet/ActionSheet;->menuItems:Ljava/util/List;

    return-void
.end method

.method public setOnClickListener(Lcom/yanhua/action_sheet/MenuItemOnClickListener;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/yanhua/action_sheet/ActionSheet;->onClickListener:Lcom/yanhua/action_sheet/MenuItemOnClickListener;

    return-void
.end method
