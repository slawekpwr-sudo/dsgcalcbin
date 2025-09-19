.class public Lorg/apache/tools/ant/types/resources/selectors/Name;
.super Ljava/lang/Object;
.source "Name.java"

# interfaces
.implements Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;


# instance fields
.field private cs:Z

.field private pattern:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->cs:Z

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->pattern:Ljava/lang/String;

    return-object v0
.end method

.method public isCaseSensitive()Z
    .locals 1

    .line 60
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->cs:Z

    return v0
.end method

.method public isSelected(Lorg/apache/tools/ant/types/Resource;)Z
    .locals 3

    .line 69
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    .line 70
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->pattern:Ljava/lang/String;

    iget-boolean v2, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->cs:Z

    invoke-static {v1, v0, v2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 73
    :cond_0
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object p1

    .line 74
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->pattern:Ljava/lang/String;

    iget-boolean v1, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->cs:Z

    invoke-static {v0, p1, v1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    :goto_0
    return p1
.end method

.method public setCaseSensitive(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->cs:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/selectors/Name;->pattern:Ljava/lang/String;

    return-void
.end method
