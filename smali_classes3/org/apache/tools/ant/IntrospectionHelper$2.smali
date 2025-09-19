.class Lorg/apache/tools/ant/IntrospectionHelper$2;
.super Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;
.source "IntrospectionHelper.java"


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/IntrospectionHelper;

.field private final synthetic val$nestedElement:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/IntrospectionHelper;Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .locals 0

    .line 498
    invoke-direct {p0, p2}, Lorg/apache/tools/ant/IntrospectionHelper$NestedCreator;-><init>(Ljava/lang/reflect/Method;)V

    iput-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$2;->this$0:Lorg/apache/tools/ant/IntrospectionHelper;

    iput-object p3, p0, Lorg/apache/tools/ant/IntrospectionHelper$2;->val$nestedElement:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method create(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 500
    iget-object p1, p0, Lorg/apache/tools/ant/IntrospectionHelper$2;->val$nestedElement:Ljava/lang/Object;

    return-object p1
.end method
