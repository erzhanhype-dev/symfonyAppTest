<?php

namespace App\Presentation\Web\Controller\Main;

use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class DefaultController
{
    #[Route('/', name: 'main')]
    public function index(): Response
    {
        return new Response('PaymentFee API');
    }
}
