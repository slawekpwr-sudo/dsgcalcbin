.class public Lme/kareluo/ui/OptionMenu;
.super Ljava/lang/Object;
.source "OptionMenu.java"


# instance fields
.field private checkable:Z

.field private checked:Z

.field private drawableBottom:Landroid/graphics/drawable/Drawable;

.field private drawableLeft:Landroid/graphics/drawable/Drawable;

.field private drawableRight:Landroid/graphics/drawable/Drawable;

.field private drawableTop:Landroid/graphics/drawable/Drawable;

.field private enable:Z

.field private id:I

.field private title:Ljava/lang/CharSequence;

.field private titleRes:I

.field private visible:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->enable:Z

    .line 38
    iput-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->visible:Z

    const/4 v1, 0x0

    .line 39
    iput-boolean v1, p0, Lme/kareluo/ui/OptionMenu;->checked:Z

    .line 40
    iput-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->checkable:Z

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lme/kareluo/ui/OptionMenu;-><init>()V

    .line 45
    iput p1, p0, Lme/kareluo/ui/OptionMenu;->titleRes:I

    return-void
.end method

.method public constructor <init>(Landroid/view/MenuItem;)V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    iput v0, p0, Lme/kareluo/ui/OptionMenu;->id:I

    .line 55
    invoke-interface {p1}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lme/kareluo/ui/OptionMenu;->title:Ljava/lang/CharSequence;

    .line 56
    invoke-interface {p1}, Landroid/view/MenuItem;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->enable:Z

    .line 57
    invoke-interface {p1}, Landroid/view/MenuItem;->isVisible()Z

    move-result v0

    iput-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->visible:Z

    .line 58
    invoke-interface {p1}, Landroid/view/MenuItem;->isChecked()Z

    move-result v0

    iput-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->checked:Z

    .line 59
    invoke-interface {p1}, Landroid/view/MenuItem;->isCheckable()Z

    move-result v0

    iput-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->checkable:Z

    .line 60
    invoke-interface {p1}, Landroid/view/MenuItem;->getOrder()I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->drawableBottom:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 68
    :cond_1
    invoke-interface {p1}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->drawableRight:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 65
    :cond_2
    invoke-interface {p1}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->drawableTop:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 62
    :cond_3
    invoke-interface {p1}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->drawableLeft:Landroid/graphics/drawable/Drawable;

    :goto_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lme/kareluo/ui/OptionMenu;-><init>()V

    .line 50
    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->title:Ljava/lang/CharSequence;

    return-void
.end method

.method private isVisible()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->visible:Z

    return v0
.end method

.method private setVisible(Z)V
    .locals 0

    .line 98
    iput-boolean p1, p0, Lme/kareluo/ui/OptionMenu;->visible:Z

    return-void
.end method


# virtual methods
.method public getDrawableBottom()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 164
    iget-object v0, p0, Lme/kareluo/ui/OptionMenu;->drawableBottom:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getDrawableLeft()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 140
    iget-object v0, p0, Lme/kareluo/ui/OptionMenu;->drawableLeft:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getDrawableRight()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 156
    iget-object v0, p0, Lme/kareluo/ui/OptionMenu;->drawableRight:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getDrawableTop()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 148
    iget-object v0, p0, Lme/kareluo/ui/OptionMenu;->drawableTop:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 77
    iget v0, p0, Lme/kareluo/ui/OptionMenu;->id:I

    return v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
    .locals 1

    .line 132
    iget-object v0, p0, Lme/kareluo/ui/OptionMenu;->title:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getTitleRes()I
    .locals 1

    .line 124
    iget v0, p0, Lme/kareluo/ui/OptionMenu;->titleRes:I

    return v0
.end method

.method public isCheckable()Z
    .locals 1

    .line 116
    iget-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->checkable:Z

    return v0
.end method

.method public isChecked()Z
    .locals 1

    .line 102
    iget-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->checked:Z

    return v0
.end method

.method public isEnable()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->enable:Z

    return v0
.end method

.method public setCheckable(Z)V
    .locals 0

    .line 120
    iput-boolean p1, p0, Lme/kareluo/ui/OptionMenu;->checkable:Z

    return-void
.end method

.method public setChecked(Z)V
    .locals 1

    .line 106
    iget-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->checkable:Z

    if-eqz v0, :cond_0

    .line 107
    iput-boolean p1, p0, Lme/kareluo/ui/OptionMenu;->checked:Z

    :cond_0
    return-void
.end method

.method public setDrawableBottom(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->drawableBottom:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setDrawableLeft(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->drawableLeft:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setDrawableRight(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->drawableRight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setDrawableTop(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->drawableTop:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setEnable(Z)V
    .locals 0

    .line 89
    iput-boolean p1, p0, Lme/kareluo/ui/OptionMenu;->enable:Z

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 81
    iput p1, p0, Lme/kareluo/ui/OptionMenu;->id:I

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lme/kareluo/ui/OptionMenu;->title:Ljava/lang/CharSequence;

    return-void
.end method

.method public setTitleRes(I)V
    .locals 0

    .line 128
    iput p1, p0, Lme/kareluo/ui/OptionMenu;->titleRes:I

    return-void
.end method

.method public toggle()V
    .locals 1

    .line 112
    iget-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->checked:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lme/kareluo/ui/OptionMenu;->setChecked(Z)V

    return-void
.end method

.method public validate(Landroid/widget/CheckedTextView;)V
    .locals 4

    .line 172
    iget v0, p0, Lme/kareluo/ui/OptionMenu;->titleRes:I

    if-lez v0, :cond_0

    .line 173
    invoke-virtual {p1, v0}, Landroid/widget/CheckedTextView;->setText(I)V

    goto :goto_0

    .line 174
    :cond_0
    iget-object v0, p0, Lme/kareluo/ui/OptionMenu;->title:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/CheckedTextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    :goto_0
    iget-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->enable:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckedTextView;->setEnabled(Z)V

    .line 176
    iget-boolean v0, p0, Lme/kareluo/ui/OptionMenu;->checked:Z

    invoke-virtual {p1, v0}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    .line 179
    iget-object v0, p0, Lme/kareluo/ui/OptionMenu;->drawableLeft:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lme/kareluo/ui/OptionMenu;->drawableTop:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lme/kareluo/ui/OptionMenu;->drawableRight:Landroid/graphics/drawable/Drawable;

    iget-object v3, p0, Lme/kareluo/ui/OptionMenu;->drawableBottom:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/widget/CheckedTextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
